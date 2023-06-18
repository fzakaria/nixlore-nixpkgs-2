From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] fakeroute: 0.2 -> 0.3
Date: Sun, 18 Jun 2023 01:42:59 +0000
Message-ID: <238347.rc1233171865@nixpkgs.nixlore.dev>
In-Reply-To: <238347.patch.1761cbc88b50@nixpkgs.nixlore.dev>
References: <238347@nixpkgs.nixlore.dev> <238347.patch.1761cbc88b50@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/238347#discussion_r1233171865
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/fakeroute/default.nix b/pkgs/tools/networking/fakeroute/default.nix
> @@ -1,25 +1,22 @@
> [...]
> -  src = fetchFromGitHub {
> -    owner = "museoa";
> -    repo = "fakeroute";
> -    rev = "f8cb9c0ae3abb4c0662d9e1fcac67eefeeac3963";
> -    sha256 = "12dhahwlpjzv79wpdpryjihamfbh4d8cfzfw4wi1jkl0dv2d41jg";
> +  src = fetchurl {
> +    url = "https://maxwell.ydns.eu/git/rnhmjoj/${pname}/releases/download/v${version}/${pname}-${version}.tar.gz";
> +    sha256 = "DoXGJm8vOlAD6ZuvVAt6bkgfahc8WgyYIXCrgqzfiWg=";

```suggestion
    hash = "sha256-DoXGJm8vOlAD6ZuvVAt6bkgfahc8WgyYIXCrgqzfiWg=";
```
