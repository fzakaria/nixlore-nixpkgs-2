From: "sikmir" <sikmir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] csvdiff: Init at 1.4.0
Date: Wed, 01 Dec 2021 23:24:27 +0000
Message-ID: <147001.rc760647751@nixpkgs.nixlore.dev>
In-Reply-To: <147001.patch.28731a2d43e7@nixpkgs.nixlore.dev>
References: <147001@nixpkgs.nixlore.dev> <147001.patch.28731a2d43e7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147001#discussion_r760647751
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/text/csvdiff/default.nix b/pkgs/tools/text/csvdiff/default.nix
> @@ -0,0 +1,25 @@
> [...]
> +buildGoModule rec {
> +  pname = "csvdiff";
> +  version = "1.4.0";
> +
> +  src = fetchFromGitHub {
> +    owner = "aswinkarthik";
> +    repo = "csvdiff";
> +    rev = "refs/tags/v${version}";

```suggestion
    rev = "v${version}";
```
