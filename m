From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mapcidr: init at 0.0.8
Date: Sat, 09 Oct 2021 17:10:16 +0000
Message-ID: <141102.rc725512367@nixpkgs.nixlore.dev>
In-Reply-To: <141102.patch.ffa4f5818afd@nixpkgs.nixlore.dev>
References: <141102@nixpkgs.nixlore.dev> <141102.patch.ffa4f5818afd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141102#discussion_r725512367
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/mapcidr/default.nix b/pkgs/tools/misc/mapcidr/default.nix
> @@ -0,0 +1,34 @@
> [...]
> +
> +    modRoot = ".";
> +    subPackages = [
> +        "cmd/mapcidr"
> +    ];
> +
> +    meta = with lib; {
> +        description = "Small utility program to perform multiple operations for a given subnet/CIDR ranges.";

```suggestion
        description = "Small utility program to perform multiple operations for a given subnet/CIDR ranges";
```

see https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#submitting-changes, section "meta.description should:"
