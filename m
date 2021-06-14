From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Adopt some chiptune (gnidorah's) packages
Date: Mon, 14 Jun 2021 11:45:30 +0000
Message-ID: <126599.rc650874288@nixpkgs.nixlore.dev>
In-Reply-To: <126599.patch.f9d0468f948a@nixpkgs.nixlore.dev>
References: <126599@nixpkgs.nixlore.dev> <126599.patch.f9d0468f948a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126599#discussion_r650874288
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/uade123/default.nix b/pkgs/applications/audio/uade123/default.nix
> @@ -1,25 +1,74 @@
> [...]
> +}:
>  
>  let
> -  version = "2.13";
> -in stdenv.mkDerivation {
> +  binPath = lib.makeBinPath [ sox lame flac vorbis-tools ];
> +in
> +stdenv.mkDerivation {

```suggestion
stdenv.mkDerivation {
```
