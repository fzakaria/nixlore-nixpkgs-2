From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Add md4c, pymd4c and mdpo packages
Date: Tue, 03 Nov 2020 22:05:42 +0000
Message-ID: <102668.rc516982922@nixpkgs.nixlore.dev>
In-Reply-To: <102668.patch.536cb7e40563@nixpkgs.nixlore.dev>
References: <102668@nixpkgs.nixlore.dev> <102668.patch.536cb7e40563@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102668#discussion_r516982922
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/mdpo/default.nix b/pkgs/development/python-modules/mdpo/default.nix
> @@ -0,0 +1,23 @@
> [...]
> +, buildPythonPackage
> +, fetchPypi
> +, polib
> +, pymd4c
> +}:
> +
> +buildPythonPackage rec {
> +  pname = "mdpo";

To comply with [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md#submitting-changes) please have the commit message name be of the format
```
<pkg-name>: <subject-line>
```
for more examples, please look at https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md#submitting-changes

in your case, the commit message should be:
```
python3Packages.mdpo: init at 0.2.36
```
