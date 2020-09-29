From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Package.aionotify: init at 0.2.0
Date: Tue, 29 Sep 2020 16:40:35 +0000
Message-ID: <98406.rc496885057@nixpkgs.nixlore.dev>
In-Reply-To: <98406.patch.25837fb34528@nixpkgs.nixlore.dev>
References: <98406@nixpkgs.nixlore.dev> <98406.patch.25837fb34528@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98406#discussion_r496885057
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/aionotify/default.nix b/pkgs/development/python-modules/aionotify/default.nix
> @@ -0,0 +1,32 @@
> [...]
> +buildPythonPackage rec {
> +  pname = "aionotify";
> +  version = "v0.2.0";
> +
> +  src = fetchFromGitHub {
> +    owner = "rbarrois";
> +    repo = "aionotify";
> +    rev = version;

```suggestion
    rev = "v${version}";
```
