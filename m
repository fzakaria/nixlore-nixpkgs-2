From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] macs2: init at 2.2.6
Date: Mon, 05 Apr 2021 16:23:39 +0000
Message-ID: <118610.rc607182326@nixpkgs.nixlore.dev>
In-Reply-To: <118610.r627966638@nixpkgs.nixlore.dev>
References: <118610@nixpkgs.nixlore.dev> <118610.r627966638@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118610#discussion_r607182326
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/biology/macs2/default.nix b/pkgs/applications/science/biology/macs2/default.nix
> @@ -0,0 +1,17 @@
> [...]
> +    meta = with lib; {
> +      description = "Model-based Analysis for ChIP-Seq";
> +      license = licenses.bsd3;
> +      maintainers = with maintainers; [ gschwartz ];
> +      platforms = platforms.linux;
> +  };
> +
> +}

```suggestion
  };
}
```
