From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fm: init at unstable-2022-06-08
Date: Sun, 06 Aug 2023 11:54:33 +0000
Message-ID: <193730.rc1285207518@nixpkgs.nixlore.dev>
In-Reply-To: <193730.patch.768be32da303@nixpkgs.nixlore.dev>
References: <193730@nixpkgs.nixlore.dev> <193730.patch.768be32da303@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/193730#discussion_r1285207518
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/file-managers/fm/default.nix b/pkgs/applications/file-managers/fm/default.nix
> @@ -0,0 +1,38 @@
> [...]
> +    gtksourceview5
> +    gtk4
> +  ];
> +  nativeBuildInputs = with pkgs; [
> +    pkg-config
> +  ];
> +
> +  meta = with lib; {

Get rid of the `with lib;`
