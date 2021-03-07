From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] unionfs-fuse: enable darwin
Date: Sun, 07 Mar 2021 18:38:14 +0000
Message-ID: <115318.rc589070120@nixpkgs.nixlore.dev>
In-Reply-To: <115318.patch.5a49c9599d8b@nixpkgs.nixlore.dev>
References: <115318@nixpkgs.nixlore.dev> <115318.patch.5a49c9599d8b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115318#discussion_r589070120
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/filesystems/unionfs-fuse/default.nix b/pkgs/tools/filesystems/unionfs-fuse/default.nix
> @@ -12,23 +12,31 @@ stdenv.mkDerivation rec {
>    };
>  
>    patches =

```suggestion
  patches = [
```
