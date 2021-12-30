From: "jakubgs" <jakubgs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] soundconverter: init at 4.0.3
Date: Thu, 30 Dec 2021 19:14:21 +0000
Message-ID: <152733.rc776840970@nixpkgs.nixlore.dev>
In-Reply-To: <152733.rc776838548@nixpkgs.nixlore.dev>
References: <152733@nixpkgs.nixlore.dev> <152733.rc776838548@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/152733#discussion_r776840970
X-GitHub-Login: jakubgs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/soundconverter/default.nix b/pkgs/applications/audio/soundconverter/default.nix
> @@ -0,0 +1,55 @@
> [...]
> +
> +  nativeBuildInputs = with pkgs; [
> +    intltool
> +    gobject-introspection
> +  ];
> +
> +  propagatedBuildInputs = with pkgs; [
> +    gobject-introspection

Though as I stated in https://github.com/NixOS/nixpkgs/pull/152733#issuecomment-1003086671 `gobject-introspection` has to be in both or it doesn't work.
