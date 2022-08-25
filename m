From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] uarmsolver: init at 0.2.4
Date: Thu, 25 Aug 2022 14:40:14 +0000
Message-ID: <188274.rc955054931@nixpkgs.nixlore.dev>
In-Reply-To: <188274.patch.f91bf752854c@nixpkgs.nixlore.dev>
References: <188274@nixpkgs.nixlore.dev> <188274.patch.f91bf752854c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/188274#discussion_r955054931
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/machine-learning/uarmsolver/default.nix b/pkgs/applications/science/machine-learning/uarmsolver/default.nix
> @@ -0,0 +1,32 @@
> [...]
> +   description = "universal Association Rule Mining Solver";
> +   homepage    = "https://github.com/firefly-cpp/uARMSolver";
> +   license     = licenses.mit;
> +   platforms   = platforms.all;
> +   maintainers = with maintainers; [ firefly-cpp ];
> +  };
> +
> +}

```suggestion
  meta = with lib; {
    description = "universal Association Rule Mining Solver";
    homepage    = "https://github.com/firefly-cpp/uARMSolver";
    license     = licenses.mit;
    platforms   = platforms.all;
    maintainers = with maintainers; [ firefly-cpp ];
  };
}
```
