From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] yt-dlp: 2023.9.24 -> 2023.10.7
Date: Sat, 07 Oct 2023 17:29:10 +0000
Message-ID: <259568.rc1349549000@nixpkgs.nixlore.dev>
In-Reply-To: <259568.patch.9f9c4cbba40c@nixpkgs.nixlore.dev>
References: <259568@nixpkgs.nixlore.dev> <259568.patch.9f9c4cbba40c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/259568#discussion_r1349549000
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/yt-dlp/default.nix b/pkgs/tools/misc/yt-dlp/default.nix
> @@ -22,11 +22,11 @@ buildPythonPackage rec {
> [...]
>    # to the latest stable release.
> -  version = "2023.9.24";
> +  version = "2023.10.7";
>  
>    src = fetchPypi {
>      inherit pname version;
> -    sha256 = "sha256-z8+1/8EgE7auS4x6KDp+RimI8bSSg94pHei/vgU7gHM=";
> +    sha256 = "sha256-/IZlepskDPZf7z/2J+Sg3jNeclk2/nDUQCxx3ZdFLzY=";

```suggestion
    hash = "sha256-/IZlepskDPZf7z/2J+Sg3jNeclk2/nDUQCxx3ZdFLzY=";
```
