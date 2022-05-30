From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gh-cal: init at 0.1.3
Date: Mon, 30 May 2022 04:43:55 +0000
Message-ID: <172187.rc884414648@nixpkgs.nixlore.dev>
In-Reply-To: <172187.rc884317092@nixpkgs.nixlore.dev>
References: <172187@nixpkgs.nixlore.dev> <172187.rc884317092@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172187#discussion_r884414648
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/gh-cal/default.nix b/pkgs/tools/misc/gh-cal/default.nix
> @@ -0,0 +1,29 @@
> [...]
> +  src = fetchCrate {
> +    inherit pname version;
> +    sha256 = "sha256-x9DekflZoXxH964isWCi6YuV3v/iIyYOuRYVgKaUBx0=";
> +  };
> +
> +  cargoSha256 = "sha256-73gqk0DjhaLGIEP5VQQlubPomxHQyg4RnY5XTgE7msQ=";
> +
> +  nativeBuildInputs = [ pkgconfig ];

> I think `pkg-config` and `pkgconfig` are aliases to each other. Should I create a new PR to fix that?

Yes but ofborg should forbid the alias. So please create a PR to fix that.
