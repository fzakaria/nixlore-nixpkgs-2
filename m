From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] plover.dev-with-plugins: init
Date: Tue, 01 Jun 2021 07:33:13 +0000
Message-ID: <119702.rc642852862@nixpkgs.nixlore.dev>
In-Reply-To: <119702.patch.125ef20bb0b6@nixpkgs.nixlore.dev>
References: <119702@nixpkgs.nixlore.dev> <119702.patch.125ef20bb0b6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119702#discussion_r642852862
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/plover/default.nix b/pkgs/applications/misc/plover/default.nix
> @@ -24,32 +29,78 @@
> [...]
>  
> -    src = fetchurl {
> -      url    = "https://github.com/openstenoproject/plover/archive/v${version}.tar.gz";
> -      sha256 = "1wxkmik1zyw5gqig5r0cas5v6f5408fbnximzw610rdisqy09rxp";
> +    src = fetchFromGitHub {
> +      owner = "openstenoproject";
> +      repo = "plover";
> +      rev = "54dbcf4ea73cc1ecc1d7c70dbe7bdb13f055d101";

```suggestion
      rev = "v${version}";
```
