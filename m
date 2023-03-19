From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ciel: init at 3.1.3
Date: Sun, 19 Mar 2023 22:34:10 +0000
Message-ID: <220006.rc1141485533@nixpkgs.nixlore.dev>
In-Reply-To: <220006.rc1133373638@nixpkgs.nixlore.dev>
References: <220006@nixpkgs.nixlore.dev> <220006.rc1133373638@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/220006#discussion_r1141485533
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/package-management/ciel/default.nix b/pkgs/tools/package-management/ciel/default.nix
> @@ -0,0 +1,58 @@
> [...]
> +rustPlatform.buildRustPackage rec {
> +  pname = "ciel";
> +  version = "3.1.3";
> +
> +  src = fetchFromGitHub {
> +    owner = "AOSC-Dev";
> +    repo = "ciel-rs";
> +    rev = "refs/tags/v{version}";

```suggestion
    rev = "refs/tags/v${version}";
```
