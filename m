From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] emacs.pkgs.matrix-client: init at 0.3.0
Date: Thu, 25 Feb 2021 10:35:38 +0000
Message-ID: <114280.rc582724272@nixpkgs.nixlore.dev>
In-Reply-To: <114280.patch.04bf318b525f@nixpkgs.nixlore.dev>
References: <114280@nixpkgs.nixlore.dev> <114280.patch.04bf318b525f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114280#discussion_r582724272
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/emacs-modes/manual-packages.nix b/pkgs/applications/editors/emacs-modes/manual-packages.nix
> @@ -128,6 +128,55 @@
> [...]
> +      (matrix-client
> +      :repo "alphapapa/matrix-client.el"
> +      :fetcher github)
> +    '';
> +
> +    meta = {
> +      description = "A chat client and API wrapper for Matrix.org";
> +      license = gpl3Plus;

Missing maintainers.
