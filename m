From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.hjson: init at 3.0.2
Date: Sun, 29 Nov 2020 01:39:33 +0000
Message-ID: <105309.rc532128817@nixpkgs.nixlore.dev>
In-Reply-To: <105309.patch.f2a2694cad24@nixpkgs.nixlore.dev>
References: <105309@nixpkgs.nixlore.dev> <105309.patch.f2a2694cad24@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105309#discussion_r532128817
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/hjson/default.nix b/pkgs/development/python-modules/hjson/default.nix
> @@ -0,0 +1,25 @@
> [...]
> +  meta = with stdenv.lib; {
> +    description = "A user interface for JSON";
> +    homepage = "https://github.com/hjson/hjson-py";
> +    license = licenses.mit;
> +    maintainers = with maintainers; [ bhipple ];
> +  };
> +
> +}

```suggestion
  };
}
```
