From: "ocfox" <ocfox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python310Packages.matplotx: init at 0.3.10
Date: Thu, 20 Apr 2023 06:37:04 +0000
Message-ID: <227075.rc1172140274@nixpkgs.nixlore.dev>
In-Reply-To: <227075.patch.40585aa568e7@nixpkgs.nixlore.dev>
References: <227075@nixpkgs.nixlore.dev> <227075.patch.40585aa568e7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/227075#discussion_r1172140274
X-GitHub-Login: ocfox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/matplotx/default.nix b/pkgs/development/python-modules/matplotx/default.nix
> @@ -0,0 +1,53 @@
> [...]
> +    rev = "v${version}";
> +    hash = "sha256-EWEiEY23uFwd/vgWVLCH/buUmgRqz1rqqlJEdXINYMg=";
> +  };
> +
> +  propagatedBuildInputs = [
> +    matplotlib
> +    numpy
> +

```suggestion
```
