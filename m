From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] soundconverter: init at 4.0.3
Date: Wed, 12 Jan 2022 16:05:43 +0000
Message-ID: <152733.rc783219869@nixpkgs.nixlore.dev>
In-Reply-To: <152733.rc776838548@nixpkgs.nixlore.dev>
References: <152733@nixpkgs.nixlore.dev> <152733.rc776838548@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/152733#discussion_r783219869
X-GitHub-Login: jtojnar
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

Again, being a build tool, it should go to `nativeBuildInputs`.
