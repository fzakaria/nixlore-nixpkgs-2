From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.camply: init at 0.22.1
Date: Sat, 06 Aug 2022 03:07:10 +0000
Message-ID: <184315.rc939472750@nixpkgs.nixlore.dev>
In-Reply-To: <184315.patch.93eb7afba7eb@nixpkgs.nixlore.dev>
References: <184315@nixpkgs.nixlore.dev> <184315.patch.93eb7afba7eb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/184315#discussion_r939472750
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/camply/default.nix b/pkgs/development/python-modules/camply/default.nix
> @@ -0,0 +1,43 @@
> [...]
> +    tenacity
> +    pydantic
> +    click
> +    rich
> +  ];
> +
> +  meta = with lib; {
> +    description = "a tool to find campsites at sold out campgrounds";

```suggestion
    description = "Tool to find campsites at sold out campgrounds";
```
