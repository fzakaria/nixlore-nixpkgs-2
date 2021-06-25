From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] inkscape-extensions.applytransforms: 0.0.0+unstable=2021-05-11
Date: Fri, 25 Jun 2021 10:31:08 +0000
Message-ID: <128037.rc658664815@nixpkgs.nixlore.dev>
In-Reply-To: <128037.rc658640989@nixpkgs.nixlore.dev>
References: <128037@nixpkgs.nixlore.dev> <128037.rc658640989@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/128037#discussion_r658664815
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/inkscape/extensions/applytransforms/default.nix b/pkgs/applications/graphics/inkscape/extensions/applytransforms/default.nix
> @@ -0,0 +1,44 @@
> [...]
> +
> +  checkInputs = [
> +    python3.pkgs.inkex
> +    python3.pkgs.pytestCheckHook
> +  ];
> +
> +  preferLocalBuild = true;
> +

This was copied from the other Inkscape extension with the rationale that it was just copying files around. I guess now that we are running tests, it is better to just cache it.
