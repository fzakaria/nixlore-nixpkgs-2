From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cargo-bitbake: init at 0.3.15
Date: Fri, 28 May 2021 22:05:10 +0000
Message-ID: <124781.rc641834638@nixpkgs.nixlore.dev>
In-Reply-To: <124781.patch.60f59884e944@nixpkgs.nixlore.dev>
References: <124781@nixpkgs.nixlore.dev> <124781.patch.60f59884e944@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124781#discussion_r641834638
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/rust/cargo-bitbake/default.nix b/pkgs/development/tools/rust/cargo-bitbake/default.nix
> @@ -0,0 +1,32 @@
> [...]
> +    description =
> +      "Cargo extension that can generate BitBake recipes utilizing the classes from meta-rust";
> +    homepage = "https://github.com/${powner}/${pname}";
> +    license = with licenses; [
> +      mit
> +      # or
> +      asl20
> +    ];

Opinionated change but re-licensing doesn't happen with any other release. Thus, a one-liner is fine :wink: 

```suggestion
    license = with licenses; [ mit asl20 ];
```
