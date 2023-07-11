From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] obs-studio: 29.0.2 -> 29.1.3
Date: Tue, 11 Jul 2023 22:28:21 +0000
Message-ID: <242814.rc1260345877@nixpkgs.nixlore.dev>
In-Reply-To: <242814.patch.cb10b111f3c2@nixpkgs.nixlore.dev>
References: <242814@nixpkgs.nixlore.dev> <242814.patch.cb10b111f3c2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/242814#discussion_r1260345877
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/obs-studio/default.nix b/pkgs/applications/video/obs-studio/default.nix
> @@ -50,20 +53,20 @@ let
> [...]
>      fetchSubmodules = true;
>    };
>  
>    patches = [
>      # Lets obs-browser build against CEF 90.1.0+
>      ./Enable-file-access-and-universal-access-for-file-URL.patch
> -    ./Provide-runtime-plugin-destination-as-relative-path.patch
> +    ./fix-nix-plugin-path.patch

Could you please include a comment here? https://github.com/jtojnar/nixpkgs-hammering/blob/main/explanations/missing-patch-comment.md
