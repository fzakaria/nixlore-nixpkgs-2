From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Samuela/jupyter stuff
Date: Wed, 04 May 2022 20:00:20 +0000
Message-ID: <171563.rc865288173@nixpkgs.nixlore.dev>
In-Reply-To: <171563.patch.e2100d5148b8@nixpkgs.nixlore.dev>
References: <171563@nixpkgs.nixlore.dev> <171563.patch.e2100d5148b8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/171563#discussion_r865288173
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/nbclient/default.nix b/pkgs/development/python-modules/nbclient/default.nix
> @@ -1,27 +1,65 @@
> [...]
>  
> -  src = fetchPypi {
> -    inherit pname version;
> -    sha256 = "sha256-QMUsm148MfrsruafICs/U+ONfBxWPeD63enX7aD9r+g=";
> +  src = fetchFromGitHub {
> +    owner = "jupyter";
> +    repo = pname;
> +    rev = "refs/tags/v${version}";

```suggestion
    rev = "v${version}";
```
