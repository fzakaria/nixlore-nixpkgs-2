From: "azahi" <azahi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tmcbeans: init at 1.4.0
Date: Tue, 30 Aug 2022 19:36:00 +0000
Message-ID: <188890.rc958859184@nixpkgs.nixlore.dev>
In-Reply-To: <188890.patch.3196a6d37e74@nixpkgs.nixlore.dev>
References: <188890@nixpkgs.nixlore.dev> <188890.patch.3196a6d37e74@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/188890#discussion_r958859184
X-GitHub-Login: azahi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/tmcbeans/default.nix b/pkgs/applications/editors/tmcbeans/default.nix
> @@ -0,0 +1,70 @@
> [...]
> +
> +  nativeBuildInputs = [ makeWrapper unzip ];
> +  buildInputs = [ perl libicns imagemagick ];
> +
> +  meta = {
> +    description = "A customized version of the Netbeans IDE for Java, C, C++ and PHP with the Test My Code system installed";
> +    homepage = "https://www.mooc.fi";
> +    license = lib.licenses.asl20;

How did you determine the license? I couldn't find anything relevant on their webpage or in the zip file, nor did I find a link to the source code.
