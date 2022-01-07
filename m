From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] python3Packages.bpycv: init at 0.2.43
Date: Fri, 07 Jan 2022 21:54:24 +0000
Message-ID: <153896.rc780550654@nixpkgs.nixlore.dev>
In-Reply-To: <153896.patch.12e1a3595cdb@nixpkgs.nixlore.dev>
References: <153896@nixpkgs.nixlore.dev> <153896.patch.12e1a3595cdb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153896#discussion_r780550654
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/yacs/default.nix b/pkgs/development/python-modules/yacs/default.nix
> @@ -0,0 +1,26 @@
> [...]
> +    sha256 = "sha256-8ds6HiBPhAt+ZZ6vmCit0SGvahshnXLql6Wv5+KeDyU=";
> +  };
> +
> +  propagatedBuildInputs = [ pyyaml ];
> +
> +  meta = with lib; {
> +    description = "Yet Another Configuration System";
> +    homepage = "Yet Another Configuration System";

```suggestion
    homepage = https://github.com/rbgirshick/yacs";
```
