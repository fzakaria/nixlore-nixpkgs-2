From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.datasets: 1.1.2 -> 1.4.1
Date: Sat, 06 Mar 2021 18:07:05 +0000
Message-ID: <115237.rc588912012@nixpkgs.nixlore.dev>
In-Reply-To: <115237.r605775624@nixpkgs.nixlore.dev>
References: <115237@nixpkgs.nixlore.dev> <115237.r605775624@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115237#discussion_r588912012
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/huggingface_hub/default.nix b/pkgs/development/python-modules/huggingface_hub/default.nix
> @@ -0,0 +1,40 @@
> [...]
> +
> +buildPythonPackage rec {
> +  pname = "huggingface_hub";
> +  version = "0.0.6";
> +
> +  src = fetchFromGitHub {
> +    owner = "huggingface";
> +    repo = pname;

```suggestion
    repo = "huggingface_hub";
```
