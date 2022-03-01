From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] oil-buku: init at 0.3.2
Date: Tue, 01 Mar 2022 17:00:25 +0000
Message-ID: <160192.rc816965898@nixpkgs.nixlore.dev>
In-Reply-To: <160192.patch.d3f07498cd42@nixpkgs.nixlore.dev>
References: <160192@nixpkgs.nixlore.dev> <160192.patch.d3f07498cd42@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/160192#discussion_r816965898
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -3580,6 +3580,8 @@ with pkgs;
>  
>    odafileconverter = libsForQt5.callPackage ../applications/graphics/odafileconverter {};
>  
> +  oil-buku = callPackage ../applications/misc/oil { };

This should probably match the attr name

```
  oil-buku = callPackage ../applications/misc/oil-buku { };
