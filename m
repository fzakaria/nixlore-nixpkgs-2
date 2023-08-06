From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] emacs: update to 29.1
Date: Sun, 06 Aug 2023 11:10:14 +0000
Message-ID: <247357.rc1285197427@nixpkgs.nixlore.dev>
In-Reply-To: <247357.patch.2160abc3eddb@nixpkgs.nixlore.dev>
References: <247357@nixpkgs.nixlore.dev> <247357.patch.2160abc3eddb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/247357#discussion_r1285197427
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/emacs/sources.nix b/pkgs/applications/editors/emacs/sources.nix
> @@ -36,52 +37,66 @@ let
> [...]
>      variant = "macport";
> +
>      src = fetchFromBitbucket {
>        owner = "mituharu";
>        repo = "emacs-mac";
> -      rev = "emacs-28.2-mac-9.1";
> -      hash = "sha256-Ne2jQ2nVLNiQmnkkOXVc5AkLVkTpm8pFC7VNY2gQjPE=";
> +      inherit rev hash;

Perhaps we could retain the emacs-28 version of this too.
