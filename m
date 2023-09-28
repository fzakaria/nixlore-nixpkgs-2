From: "clkamp" <clkamp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] justbuild: init at 1.2.1
Date: Thu, 28 Sep 2023 12:15:32 +0000
Message-ID: <256884.rc1340041089@nixpkgs.nixlore.dev>
In-Reply-To: <256884.rc1339993189@nixpkgs.nixlore.dev>
References: <256884@nixpkgs.nixlore.dev> <256884.rc1339993189@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/256884#discussion_r1340041089
X-GitHub-Login: clkamp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/build-managers/justbuild/default.nix b/pkgs/development/tools/build-managers/justbuild/default.nix
> @@ -0,0 +1,178 @@
> [...]
> +      microsoft-gsl
> +      nlohmann_json
> +
> +      # Dependencies of the compiled just-mr
> +      curl
> +      libarchive
> +    ]
> +    ++ lib.optional useClang clang;

Thanks for pointing this out, it was just a remainder from an earlier try. Is removed in the next version.
