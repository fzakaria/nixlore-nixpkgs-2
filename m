From: "0x1a8510f2" <0x1a8510f2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] cockpit: init at 284
Date: Sat, 28 Jan 2023 15:12:22 +0000
Message-ID: <209192.c1407418617@nixpkgs.nixlore.dev>
In-Reply-To: <209192@nixpkgs.nixlore.dev>
References: <209192@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209192#issuecomment-1407418617
X-GitHub-Login: 0x1a8510f2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Wanted to try this PR out but I can't seem to get cockpit to start. It fails with the following error (`journalctl -xeu cockpit`):

```
cockpit-certificate-ensure[18186]: /nix/store/pcrdnacm4vrz14jcd0x90azcpwzkd2gi-cockpit-282.1/libexec/.cockpit-certificate-helper-wrapped: line 25: sscg: command not found
cockpit-certificate-ensure[18187]: .......+..+.+........+.+++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++*.....+....+...+++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++*.>
cockpit-certificate-ensure[18187]: .+.....+....+.....+.+++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++*....+...+....+...+.....+.......+.....+.......+.....+.+.....+...............+....+...>
cockpit-certificate-ensure[18187]: -----
cockpit-certificate-ensure[18188]: mv: cannot move '0-self-signed.cert' to '/etc/cockpit/ws-certs.d/0-self-signed.cert': No such file or directory
cockpit-certificate-ensure[18178]: cockpit-certificate-ensure: /nix/store/pcrdnacm4vrz14jcd0x90azcpwzkd2gi-cockpit-282.1/libexec/cockpit-certificate-helper exited with non-zero status 1
systemd[1]: cockpit.service: Control process exited, code=exited, status=1/FAILURE
```
