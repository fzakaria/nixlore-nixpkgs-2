From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] ardour: add a videoSupport option, harvid: init at 0.8.3, xjadeo: init at 0.8.10
Date: Fri, 05 Mar 2021 00:53:43 +0000
Message-ID: <115121.rc587945039@nixpkgs.nixlore.dev>
In-Reply-To: <115121.patch.450a1571e495@nixpkgs.nixlore.dev>
References: <115121@nixpkgs.nixlore.dev> <115121.patch.450a1571e495@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115121#discussion_r587945039
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/video/harvid/default.nix b/pkgs/tools/video/harvid/default.nix
> @@ -0,0 +1,42 @@
> [...]
> +stdenv.mkDerivation {
> +  pname = "harvid";
> +  version = "0.8.3";
> +
> +  src = fetchFromGitHub {
> +    owner = "x42";
> +    repo = "harvid";
> +    rev = "d71921ba52efd1362973df850213eebe97a7ecc6";

```suggestion
    rev = "v${version}";
```
