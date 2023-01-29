From: "Zahrun" <Zahrun@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] apx: init at 1.4.2
Date: Sun, 29 Jan 2023 18:31:57 +0000
Message-ID: <212142.c1407737153@nixpkgs.nixlore.dev>
In-Reply-To: <212142@nixpkgs.nixlore.dev>
References: <212142@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/212142#issuecomment-1407737153
X-GitHub-Login: Zahrun
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I get this issue
```
[aroun@nixos:~]$ apx install --aur latte-dock
2023/01/29 23:59:20 Unsupported setup detected, set a default distro and package manager in the config file
```
In /nix/store/kvh10q70l875s52406ag7ym5qlq2jzry-apx-1.4.2/etc/apx/config.json I have
```
{
  "containername": "apx_managed",
  "image": "docker.io/library/ubuntu",
  "pkgmanager": "apt",
  "distroboxpath": "/nix/store/2jgyrrlhy2alrqlp53zd8y9v55sf0a46-distrobox-1.4.2.1/bin/distrobox"
}
```
Any idea?
