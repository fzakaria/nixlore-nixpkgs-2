From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libsystemtap: 4.6 -> 5.0
Date: Thu, 28 Oct 2021 14:41:01 +0000
Message-ID: <143389.rc738464490@nixpkgs.nixlore.dev>
In-Reply-To: <143389.patch.0e5bf23322c5@nixpkgs.nixlore.dev>
References: <143389@nixpkgs.nixlore.dev> <143389.patch.0e5bf23322c5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/143389#discussion_r738464490
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libsystemtap/default.nix b/pkgs/development/libraries/libsystemtap/default.nix
> @@ -2,12 +2,12 @@
> [...]
> +  version = "4.5";
>  
>    src = fetchgit {
>      url = "git://sourceware.org/git/systemtap.git";
>      rev = "4051c70c9318c837981384cbb23f3e9eb1bd0892";
> -    sha256 = "0sd8n3j3rishks3gyqj2jyqhps7hmlfjyz8i0w8v98cczhhh04rq";
> +    sha256 = "sha256-OBMAIfyMobQRBxF9Lx2t8OgLsZdCYv+GnlDHPOSwqGk=";
>      fetchSubmodules = false;

```suggestion
```
this is the default and can be removed.
