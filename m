From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cargo-hakari: init at 0.9.14
Date: Mon, 29 Aug 2022 20:13:52 +0000
Message-ID: <188653.rc957754814@nixpkgs.nixlore.dev>
In-Reply-To: <188653.patch.b2ecbfeff29e@nixpkgs.nixlore.dev>
References: <188653@nixpkgs.nixlore.dev> <188653.patch.b2ecbfeff29e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/188653#discussion_r957754814
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/rust/cargo-hakari/default.nix b/pkgs/development/tools/rust/cargo-hakari/default.nix
> @@ -0,0 +1,28 @@
> [...]
> +      and cumulatively by 20-25% or more.
> +    '';
> +    homepage = "https://crates.io/crates/cargo-hakari";
> +
> +    license = with licenses; [ mit asl20 ];
> +    maintainers = with maintainers; [ macalinao ];
> +  };
> +

```suggestion
    homepage = "https://crates.io/crates/cargo-hakari";
    license = with licenses; [ mit asl20 ];
    maintainers = with maintainers; [ macalinao ];
  };
```
