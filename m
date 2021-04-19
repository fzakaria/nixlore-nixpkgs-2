From: "jbedo" <jbedo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sqlitecpp: init 3.1.1
Date: Mon, 19 Apr 2021 23:40:33 +0000
Message-ID: <99063.rc616246132@nixpkgs.nixlore.dev>
In-Reply-To: <99063.rc604292245@nixpkgs.nixlore.dev>
References: <99063@nixpkgs.nixlore.dev> <99063.rc604292245@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/99063#discussion_r616246132
X-GitHub-Login: jbedo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/sqlitecpp/default.nix b/pkgs/development/libraries/sqlitecpp/default.nix
> @@ -0,0 +1,23 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "SRombauts";
> +    repo = pname;
> +    rev = version;
> +    sha256 = "1c2yyipiqswi5sf9xmpsgw6l1illzmcpkjm56agk6kl2hay23lgr";
> +  };
> +
> +  nativeBuildInputs = [ cmake ];

This is great, I tested this and it worked. I'm ambivalent about propagating sqlite, what's typical behaviour for libraries in nixpkgs?
