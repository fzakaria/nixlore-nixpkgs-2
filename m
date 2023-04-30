From: "unode" <unode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Apps launched by xdg-open can misbehave when called from FHS envs or wrapped programs
Date: Sun, 30 Apr 2023 20:59:34 +0000
Message-ID: <160923.c1529137974@nixpkgs.nixlore.dev>
In-Reply-To: <160923@nixpkgs.nixlore.dev>
References: <160923@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/160923#issuecomment-1529137974
X-GitHub-Login: unode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@lilyinstarlight yes. Both `gio open` and `xdg-open` open a new nixos.org tab in Firefox:

```
% systemd-run --user -t -S
Running as unit: run-u38802.service
Press ^] three times within 1s to disconnect TTY.
% gio open https://nixos.org/
% xdg-open https://nixos.org/
(objectpath '/org/freedesktop/portal/desktop/request/1_38806/t',)
```
