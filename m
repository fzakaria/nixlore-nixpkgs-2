From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] locate-dominating-file: init 0.0.1
Date: Thu, 19 Jan 2023 23:39:56 +0000
Message-ID: <210256.rc1081978399@nixpkgs.nixlore.dev>
In-Reply-To: <210256.patch.5873421888a2@nixpkgs.nixlore.dev>
References: <210256@nixpkgs.nixlore.dev> <210256.patch.5873421888a2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/210256#discussion_r1081978399
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/locate-dominating-file/default.nix b/pkgs/tools/misc/locate-dominating-file/default.nix
> @@ -0,0 +1,56 @@
> [...]
> +in
> +stdenvNoCC.mkDerivation {
> +  pname = "locate-dominating-file";
> +  inherit version;
> +  src = fetchFromGitHub {
> +    owner = "roman";
> +    repo = "locate-dominating-file";
> +    rev = version;

According to upstream :) it should be
```suggestion
    rev = "v${version}";
```
