From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.scikitimage: 0.18.1 -> 0.18.3
Date: Thu, 09 Sep 2021 08:08:58 +0000
Message-ID: <137038.rc705091623@nixpkgs.nixlore.dev>
In-Reply-To: <137038.patch.7f7525794ae9@nixpkgs.nixlore.dev>
References: <137038@nixpkgs.nixlore.dev> <137038.patch.7f7525794ae9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/137038#discussion_r705091623
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/scikit-image/default.nix b/pkgs/development/python-modules/scikit-image/default.nix
> @@ -11,20 +12,28 @@
> [...]
>  
> -  src = fetchPypi {
> -    inherit pname version;
> -    sha256 = "fbb618ca911867bce45574c1639618cdfb5d94e207432b19bc19563d80d2f171";
> +  src = fetchFromGitHub {
> +    owner = pname;
> +    repo = pname;
> +    rev = "v0.18.3";

```suggestion
    rev = "v${version}";
```
