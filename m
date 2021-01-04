From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.whois: init at 0.9.7
Date: Mon, 04 Jan 2021 10:54:28 +0000
Message-ID: <108381.rc551246164@nixpkgs.nixlore.dev>
In-Reply-To: <108381.patch.7be007372e86@nixpkgs.nixlore.dev>
References: <108381@nixpkgs.nixlore.dev> <108381.patch.7be007372e86@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108381#discussion_r551246164
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/whois/default.nix b/pkgs/development/python-modules/whois/default.nix
> @@ -0,0 +1,31 @@
> [...]
> +    sha256 = "1rbc4xif4dn455vc8dhxdvwszrb0nik5q9fy12db6mxfx6zikb7z";
> +  };
> +
> +  # whois is needed
> +  propagatedBuildInputs = [ inetutils ];
> +
> +  # tests require network access
> +  doCheck = false;

```suggestion
  doCheck = false;
  pythonImportsCheck = [ "whois" ];
```
