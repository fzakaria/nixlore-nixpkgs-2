From: "kilianar" <kilianar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3.pkgs.xdot: 1.2 -> 1.3
Date: Fri, 06 Oct 2023 11:34:15 +0000
Message-ID: <255254.rc1348605056@nixpkgs.nixlore.dev>
In-Reply-To: <255254.patch.2f244e3647bd@nixpkgs.nixlore.dev>
References: <255254@nixpkgs.nixlore.dev> <255254.patch.2f244e3647bd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/255254#discussion_r1348605056
X-GitHub-Login: kilianar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/xdot/default.nix b/pkgs/development/python-modules/xdot/default.nix
> @@ -1,31 +1,58 @@
> [...]
> -  src = fetchPypi {
> -    inherit pname version;
> -    sha256 = "3df91e6c671869bd2a6b2a8883fa3476dbe2ba763bd2a7646cf848a9eba71b70";
> +  src = fetchFromGitHub {
> +    owner = "jrfonseca";
> +    repo = "xdot.py";
> +    rev = version;
> +    sha256 = "sha256-0UfvN7z7ThlFu825h03Z5Wur9zbiUpvD5cb5gcIhQQI=";

```suggestion
    hash = "sha256-0UfvN7z7ThlFu825h03Z5Wur9zbiUpvD5cb5gcIhQQI=";
```
