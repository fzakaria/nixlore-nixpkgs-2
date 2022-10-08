From: "marsam" <marsam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sml: init at 24d762d
Date: Sat, 08 Oct 2022 20:47:15 +0000
Message-ID: <194815.rc990693645@nixpkgs.nixlore.dev>
In-Reply-To: <194815@nixpkgs.nixlore.dev>
References: <194815@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194815#discussion_r990693645
X-GitHub-Login: marsam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/boost-ext/sml/default.nix b/pkgs/development/libraries/boost-ext/sml/default.nix
> @@ -0,0 +1,42 @@
> [...]
> +, cmake
> +, gcc
> +, fetchFromGitHub
> +, boost
> +}:
> +
> +stdenv.mkDerivation rec {
> +  name = "sml";

```suggestion
  pname = "sml";
```
