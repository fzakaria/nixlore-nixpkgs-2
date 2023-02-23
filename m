From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] jefferson: init at 0.4.2
Date: Thu, 23 Feb 2023 23:05:50 +0000
Message-ID: <217843.rc1116339167@nixpkgs.nixlore.dev>
In-Reply-To: <217843.patch.0edd6eb328a8@nixpkgs.nixlore.dev>
References: <217843@nixpkgs.nixlore.dev> <217843.patch.0edd6eb328a8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/217843#discussion_r1116339167
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/cstruct/default.nix b/pkgs/development/python-modules/cstruct/default.nix
> @@ -0,0 +1,33 @@
> [...]
> +  pname = "cstruct";
> +  version = "5.2";
> +
> +  src = fetchFromGitHub {
> +    owner = "andreax79";
> +    repo = "python-cstruct";
> +    rev = "v${version}";
> +    sha256 = "sha256-Dwogf0mmxFyBV7tPsuKV6gMZLPSCm7YhzqgJNHpaPFA=";

```suggestion
    hash = "sha256-Dwogf0mmxFyBV7tPsuKV6gMZLPSCm7YhzqgJNHpaPFA=";
```
