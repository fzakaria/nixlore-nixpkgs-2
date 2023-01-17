From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] resgate: init at 1.7.5
Date: Tue, 17 Jan 2023 13:34:20 +0000
Message-ID: <211061.rc1072214473@nixpkgs.nixlore.dev>
In-Reply-To: <211061.patch.496db77f2be6@nixpkgs.nixlore.dev>
References: <211061@nixpkgs.nixlore.dev> <211061.patch.496db77f2be6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/211061#discussion_r1072214473
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/resgate/default.nix b/pkgs/servers/resgate/default.nix
> @@ -0,0 +1,28 @@
> [...]
> +    repo = pname;
> +    rev = "v${version}";
> +    hash = "sha256-CAK2BjHa/l4cAWUKL0hGjqKi/Cdg+/K/MlnDreB69YE=";
> +  };
> +
> +  vendorHash = "sha256-6uLCZvvQ8lRug6TlavQ1t73RqJlLCRxTwUhMp3OMMB0=";
> +
> +  doCheck = false;

Can you add a comment to explain why this is disabled?
