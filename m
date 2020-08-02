From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.pyHS100: init at 0.3.5.1
Date: Sun, 02 Aug 2020 01:54:31 +0000
Message-ID: <94483.rc464019702@nixpkgs.nixlore.dev>
In-Reply-To: <94483.patch.12547844376a@nixpkgs.nixlore.dev>
References: <94483@nixpkgs.nixlore.dev> <94483.patch.12547844376a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94483#discussion_r464019702
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/click-datetime/default.nix b/pkgs/development/python-modules/click-datetime/default.nix
> @@ -0,0 +1,28 @@
> [...]
> +buildPythonPackage rec {
> +  pname = "click-datetime";
> +  version = "0.2";
> +
> +  src = fetchFromGitHub {
> +    owner = "click-contrib";
> +    repo = pname;
> +    rev = "0.2.0";

```suggestion
    rev = version;
```
