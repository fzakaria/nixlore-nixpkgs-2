From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: steam fails to install on fresh build on nixos 21.05 and on nixos unstable
Date: Tue, 23 Nov 2021 06:14:05 +0000
Message-ID: <147075.c976192500@nixpkgs.nixlore.dev>
In-Reply-To: <147075@nixpkgs.nixlore.dev>
References: <147075@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/147075#issuecomment-976192500
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Do you have an overlay? I notice that I get a different drv path:
```
[22:11:49] jon@nixos ~/projects/nixpkgs ((263ef4cc414...))
$ nix-instantiate -A steam
/nix/store/bqcgp1pmzr7lfdbcy5ryxv6gl7pmy3lz-steam.drv
```
