From: "loewenheim" <loewenheim@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rusti-cal: init at 1.1.0
Date: Fri, 08 Sep 2023 09:38:54 +0000
Message-ID: <253975.rc1319618650@nixpkgs.nixlore.dev>
In-Reply-To: <253975.r1617080421@nixpkgs.nixlore.dev>
References: <253975@nixpkgs.nixlore.dev> <253975.r1617080421@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/253975#discussion_r1319618650
X-GitHub-Login: loewenheim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/rusti-cal/default.nix b/pkgs/applications/misc/rusti-cal/default.nix
> @@ -0,0 +1,24 @@
> [...]
> +
> +  src = fetchFromGitHub {
> +    owner = "arthurhenrique";
> +    repo = pname;
> +    rev = "v${version}";
> +    sha256 = "sha256-pdsP2nuJh30BzqIyxSQXak/rceA4hI9jBYy1dDVEIvI=";
> +  };
> +

```suggestion
  buildInputs = lib.optionals stdenv.isDarwin [ Foundation ];

```
