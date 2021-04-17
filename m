From: "ulrikstrid" <ulrikstrid@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] python3Packages.pysmartapp, python3Packages.pysmartthings, python3Packages.smhi, python3Packages.homeconnect
Date: Sat, 17 Apr 2021 12:13:22 +0000
Message-ID: <119628.rc615248171@nixpkgs.nixlore.dev>
In-Reply-To: <119628.rc615075795@nixpkgs.nixlore.dev>
References: <119628@nixpkgs.nixlore.dev> <119628.rc615075795@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119628#discussion_r615248171
X-GitHub-Login: ulrikstrid
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/smhi/default.nix b/pkgs/development/python-modules/smhi/default.nix
> @@ -0,0 +1,55 @@
> [...]
> +, requests-toolbelt
> +}:
> +
> +buildPythonPackage rec {
> +  pname = "smhi";
> +  version = "1.0.13";
> +
> +  src = fetchPypi {

Yes, tests communicate with that url
