From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nnn: fix file mime opts on darwin
Date: Sat, 29 Jul 2023 08:37:27 +0000
Message-ID: <243519.rc1278269138@nixpkgs.nixlore.dev>
In-Reply-To: <243519.patch.70680e8dc736@nixpkgs.nixlore.dev>
References: <243519@nixpkgs.nixlore.dev> <243519.patch.70680e8dc736@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243519#discussion_r1278269138
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/file-managers/nnn/default.nix b/pkgs/applications/file-managers/nnn/default.nix
> @@ -34,6 +34,7 @@ stdenv.mkDerivation (finalAttrs: {
>    };
>  
>    patches = [
> +    ./darwin-fix-file-mime-opts.patch

Could you please add a comment explaining why this patch is needed and when it should be removed (eg. Is there an issue upstream about it?)

Also: https://github.com/jtojnar/nixpkgs-hammering/blob/main/explanations/missing-patch-comment.md
