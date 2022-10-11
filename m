From: "SebTM" <SebTM@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] obs-studio: 28.0.3 (additional to 27.x)
Date: Tue, 11 Oct 2022 14:46:02 +0000
Message-ID: <194578.rc992426041@nixpkgs.nixlore.dev>
In-Reply-To: <194578.rc990998474@nixpkgs.nixlore.dev>
References: <194578@nixpkgs.nixlore.dev> <194578.rc990998474@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194578#discussion_r992426041
X-GitHub-Login: SebTM
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/obs-studio/default.nix b/pkgs/applications/video/obs-studio/default.nix
> @@ -46,19 +51,20 @@ let
> [...]
> +    sha256 = "sha256-+4H1BjEgxqkAEvRyr2Tg3wXutnMvlYQEdT5jz644fMA=";
>      fetchSubmodules = true;
>    };
>  
>    patches = [
>      # Lets obs-browser build against CEF 90.1.0+
>      ./Enable-file-access-and-universal-access-for-file-URL.patch
> +    ./Provide-runtime-plugin-destination-as-relative-path.patch

> OBS_PLUGIN_DESTINATION isn't a runtime envvar

Tried it out and didn't worked for me so this explains it 👍🏻
