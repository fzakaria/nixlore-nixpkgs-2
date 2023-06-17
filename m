From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] npm-check: init at 6.0.1
Date: Sat, 17 Jun 2023 02:33:35 +0000
Message-ID: <237510.rc1232934674@nixpkgs.nixlore.dev>
In-Reply-To: <237510.patch.3d011bcfb209@nixpkgs.nixlore.dev>
References: <237510@nixpkgs.nixlore.dev> <237510.patch.3d011bcfb209@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/237510#discussion_r1232934674
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/npm-check/default.nix b/pkgs/development/tools/npm-check/default.nix
> @@ -0,0 +1,30 @@
> [...]
> +  npmDepsHash = "sha256-KRLgLWikcCWMF8/cOxThom6DHE9ar6WO/9HtosJQnLE=";
> +
> +  npmFlags = [ "--legacy-peer-deps" ];
> +
> +  dontNpmBuild = true;
> +
> +  meta = with lib; {
> +    description = "Check for outdated, incorrect, and unused dependencies.";

```suggestion
    description = "Check for outdated, incorrect, and unused dependencies";
```
Please remove the trailing period.
