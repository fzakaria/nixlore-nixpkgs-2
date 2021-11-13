From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.stanza: init 1.3.0
Date: Sat, 13 Nov 2021 18:29:55 +0000
Message-ID: <143679.rc748751357@nixpkgs.nixlore.dev>
In-Reply-To: <143679.patch.aa6463cae654@nixpkgs.nixlore.dev>
References: <143679@nixpkgs.nixlore.dev> <143679.patch.aa6463cae654@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/143679#discussion_r748751357
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/stanza/default.nix b/pkgs/development/python-modules/stanza/default.nix
> @@ -0,0 +1,49 @@
> [...]
> +buildPythonPackage rec {
> +  pname = "stanza";
> +  version = "1.3.0";
> +
> +  src = fetchFromGitHub {
> +    owner = "stanfordnlp";
> +    repo = pname;
> +    rev = "v" + version;

```suggestion
    rev = "v${version}";
```
