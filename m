From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Add KiKit and dependencies
Date: Sat, 11 Mar 2023 03:37:39 +0000
Message-ID: <211829.rc1133023898@nixpkgs.nixlore.dev>
In-Reply-To: <211829.patch.33e71cd62938@nixpkgs.nixlore.dev>
References: <211829@nixpkgs.nixlore.dev> <211829.patch.33e71cd62938@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/211829#discussion_r1133023898
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pcbnew-transition/default.nix b/pkgs/development/python-modules/pcbnew-transition/default.nix
> @@ -0,0 +1,33 @@
> [...]
> +  meta = with lib; {
> +    description = "Library that allows you to support both KiCAD 5 and KiCAD 6 in your plugins";
> +    homepage = "https://github.com/yaqwsx/pcbnewTransition";
> +    license = licenses.mit;
> +    maintainers = with maintainers; [ tmarkus ];
> +  };
> +}
> +

```suggestion
```
