From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.pytm: init at 1.2.0
Date: Tue, 26 Oct 2021 12:13:32 +0000
Message-ID: <142609.rc736471450@nixpkgs.nixlore.dev>
In-Reply-To: <142609.patch.9d03ddeca9a4@nixpkgs.nixlore.dev>
References: <142609@nixpkgs.nixlore.dev> <142609.patch.9d03ddeca9a4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142609#discussion_r736471450
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pytm/default.nix b/pkgs/development/python-modules/pytm/default.nix
> @@ -0,0 +1,34 @@
> [...]
> +buildPythonPackage rec {
> +  pname = "pytm";
> +  version = "1.2.0";
> +  disabled = pythonOlder "3.6";
> +
> +  src = fetchFromGitHub {
> +    owner = "izar";
> +    repo = "${pname}";

```suggestion
    repo = pname;
```
