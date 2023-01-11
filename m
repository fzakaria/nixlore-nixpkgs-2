From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] zram-generator: init at 1.1.2
Date: Wed, 11 Jan 2023 12:16:25 +0000
Message-ID: <210190.c1378663461@nixpkgs.nixlore.dev>
In-Reply-To: <210190@nixpkgs.nixlore.dev>
References: <210190@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/210190#issuecomment-1378663461
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

One remaining issue: systemd-makefs fails to find mkswap @NixOS/systemd 
```
Jan 11 20:14:26 local zram-generator[825]: Error: /nix/store/xxxxx-systemd-252.1/lib/systemd/systemd-makefs failed with exit code 1
Jan 11 20:14:26 local systemd-makefs[826]: mkswap binary not available.
Jan 11 20:14:26 local systemd[1]: Starting Create swap on /dev/zram0...
```
