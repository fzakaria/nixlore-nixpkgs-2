From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] maid: init at 0.10
Date: Fri, 01 Dec 2023 16:45:15 +0000
Message-ID: <254337.rc1412350335@nixpkgs.nixlore.dev>
In-Reply-To: <254337@nixpkgs.nixlore.dev>
References: <254337@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/254337#discussion_r1412350335
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ma/maid/package.nix b/pkgs/by-name/ma/maid/package.nix
> @@ -0,0 +1,23 @@
> [...]
> +  passthru.updateScript = bundlerUpdateScript "maid";
> +
> +  passthru.tests.run = callPackage ./test.nix { };
> +
> +  meta = with lib; {
> +    description = "Rule-based file mover and cleaner in Ruby";
> +    homepage = "https://rubygems.org/gems/maid";
> +    license = licenses.gpl2;

```suggestion
    license = licenses.gpl2Only;
```
