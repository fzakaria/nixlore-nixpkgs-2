From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] liana: init at 2.0
Date: Fri, 08 Sep 2023 21:50:24 +0000
Message-ID: <252917.rc1320368854@nixpkgs.nixlore.dev>
In-Reply-To: <252917@nixpkgs.nixlore.dev>
References: <252917@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/252917#discussion_r1320368854
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/blockchains/liana/default.nix b/pkgs/applications/blockchains/liana/default.nix
> @@ -0,0 +1,80 @@
> [...]
> +
> +  meta = with lib; {
> +    description = "A Bitcoin wallet leveraging on-chain timelocks for safety and recovery";
> +    homepage = "https://wizardsardine.com/liana";
> +    license = licenses.bsd3;
> +    maintainers = with maintainers; [ dunxen ];
> +    platforms = platforms.linux;
> +  };

```suggestion
    broken = stdenv.isAarch64;
  };
```
