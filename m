From: "midchildan" <midchildan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] epgstation: fix build
Date: Fri, 13 May 2022 04:20:27 +0000
Message-ID: <172801.rc871987850@nixpkgs.nixlore.dev>
In-Reply-To: <172801.patch.6a0c84d59493@nixpkgs.nixlore.dev>
References: <172801@nixpkgs.nixlore.dev> <172801.patch.6a0c84d59493@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172801#discussion_r871987850
X-GitHub-Login: midchildan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/epgstation/default.nix b/pkgs/applications/video/epgstation/default.nix
> @@ -49,21 +37,14 @@ let
> [...]
>      # This is set to false to keep devDependencies at build time. Build time
>      # dependencies are pruned afterwards.
>      production = false;
>  
>      buildInputs = [ bash ];
> -    nativeBuildInputs = [
> -      nodejs
> -      workaround-opencollective-buildfailures

The deleted lines IIRC was added to work around build failures. They no longer appear to be necessary.
