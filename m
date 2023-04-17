From: "06kellyjac" <06kellyjac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sbomnix: init at 1.4.5
Date: Mon, 17 Apr 2023 10:11:04 +0000
Message-ID: <224993.rc1168470625@nixpkgs.nixlore.dev>
In-Reply-To: <224993.patch.8fae5ee32130@nixpkgs.nixlore.dev>
References: <224993@nixpkgs.nixlore.dev> <224993.patch.8fae5ee32130@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224993#discussion_r1168470625
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/sbomnix/default.nix b/pkgs/tools/security/sbomnix/default.nix
> @@ -0,0 +1,48 @@
> [...]
> +    reuse
> +    python3Packages.colorlog
> +    python3Packages.graphviz
> +    python3Packages.numpy
> +    python3Packages.packageurl-python
> +    python3Packages.pandas
> +    python3Packages.requests
> +    python3Packages.tabulate

```suggestion
    colorlog
    graphviz
    numpy
    packageurl-python
    pandas
    requests
    tabulate
```

After the change suggested in all-packages
