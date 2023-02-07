From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] flaresolverr: init at 3.0.2
Date: Tue, 07 Feb 2023 00:10:20 +0000
Message-ID: <214563.rc1098045561@nixpkgs.nixlore.dev>
In-Reply-To: <214563.patch.4f755346aa67@nixpkgs.nixlore.dev>
References: <214563@nixpkgs.nixlore.dev> <214563.patch.4f755346aa67@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/214563#discussion_r1098045561
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/flaresolverr/default.nix b/pkgs/servers/flaresolverr/default.nix
> @@ -0,0 +1,52 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = pname;
> +    repo = pname;
> +    rev = "v${version}";
> +    sha256 = "sha256-zpeJf1CaQ4bsncZz44sH+tFKddYrZf7YdNYL50d9GA4=";
> +  };
> +
> +  buildInputs = [ pkgs.makeWrapper ];

```suggestion
  buildInputs = [ makeWrapper ];
```
