From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] dyff: init at 1.4.3
Date: Fri, 20 Aug 2021 10:36:43 +0000
Message-ID: <134772.rc692846657@nixpkgs.nixlore.dev>
In-Reply-To: <134772.patch.a2027edd2033@nixpkgs.nixlore.dev>
References: <134772@nixpkgs.nixlore.dev> <134772.patch.a2027edd2033@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/134772#discussion_r692846657
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/dyff/default.nix b/pkgs/development/tools/dyff/default.nix
> @@ -0,0 +1,33 @@
> [...]
> +      Each difference is referenced by its location in the YAML document by
> +      using either the Spruce or go-patch path syntax.
> +    '';
> +    homepage = "https://github.com/homeport/dyff";
> +    license = licenses.mit;
> +    maintainers = with maintainers; [ edlimerkaj ];
> +
> +  };

```suggestion
    maintainers = with maintainers; [ edlimerkaj ];
  };
```
