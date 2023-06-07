From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] free-proxy: init at 1.1.0
Date: Wed, 07 Jun 2023 14:17:27 +0000
Message-ID: <211693.rc1221681963@nixpkgs.nixlore.dev>
In-Reply-To: <211693.patch.6529708814bb@nixpkgs.nixlore.dev>
References: <211693@nixpkgs.nixlore.dev> <211693.patch.6529708814bb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/211693#discussion_r1221681963
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/free-proxy/default.nix b/pkgs/development/python-modules/free-proxy/default.nix
> @@ -0,0 +1,37 @@
> [...]
> +  version = "1.1.0";
> +
> +  # Pypi does not contain tests
> +  src = fetchFromGitHub {
> +    owner = "jundymek";
> +    repo = "free-proxy";
> +    rev = version;
> +    sha256 = "sha256-BxhhTAKNeuPa07jP+5G7saED5DO5ZQlhcvwGXAN0+5Y=";

```suggestion
    hash = "sha256-BxhhTAKNeuPa07jP+5G7saED5DO5ZQlhcvwGXAN0+5Y=";
```
