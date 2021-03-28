From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tex-match: init at 1.2.0
Date: Sun, 28 Mar 2021 21:33:29 +0000
Message-ID: <117545.rc602935639@nixpkgs.nixlore.dev>
In-Reply-To: <117545.patch.9063f676b790@nixpkgs.nixlore.dev>
References: <117545@nixpkgs.nixlore.dev> <117545.patch.9063f676b790@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117545#discussion_r602935639
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/typesetting/tex/tex-match/default.nix b/pkgs/tools/typesetting/tex/tex-match/default.nix
> @@ -0,0 +1,31 @@
> [...]
> +  pname = "tex-match";
> +  inherit version;
> +
> +  src = fetchFromGitHub {
> +    owner = "zoeyfyi";
> +    repo = "TeX-Match";
> +    rev = "v${version}";
> +    sha256 = "093wrw4pq1llaivc644r93g96wq5alvh93rdswr6p58zqkqw4zgg";

```
hash mismatch in fixed-output derivation '/nix/store/sjzbf4hfijz1rm5880dj6b9wnamaaqvw-source':
  wanted: sha256:093wrw4pq1llaivc644r93g96wq5alvh93rdswr6p58zqkqw4zgg
  got:    sha256:1mmiwaks89xxpckbw71b22f08bvnms01jd8vzg11sj8gdfs6w5ps
```
```suggestion
    sha256 = "1mmiwaks89xxpckbw71b22f08bvnms01jd8vzg11sj8gdfs6w5ps";
```
