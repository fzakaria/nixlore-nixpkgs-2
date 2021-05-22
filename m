From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] git-aggregator: init at 1.8.1
Date: Sat, 22 May 2021 11:00:35 +0000
Message-ID: <124009.rc637389186@nixpkgs.nixlore.dev>
In-Reply-To: <124009.patch.72f225cad421@nixpkgs.nixlore.dev>
References: <124009@nixpkgs.nixlore.dev> <124009.patch.72f225cad421@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124009#discussion_r637389186
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/git-aggregator/default.nix b/pkgs/development/tools/git-aggregator/default.nix
> @@ -0,0 +1,41 @@
> [...]
> +  '';
> +
> +  meta = with lib; {
> +    description = "Manage the aggregation of git branches from different remotes to build a consolidated one.";
> +    homepage = "https://github.com/acsone/git-aggregator";
> +    license = licenses.agpl3Plus;
> +    maintainers = with maintainers; [ lourkeur ];
> +    platforms = platforms.all;

```suggestion
```

set by buildPythonApplication to the right subset of all.
