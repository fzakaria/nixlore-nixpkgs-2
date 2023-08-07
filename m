From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] ucblogo: init at 6.2.2
Date: Mon, 07 Aug 2023 21:28:27 +0000
Message-ID: <204748.rc1286398716@nixpkgs.nixlore.dev>
In-Reply-To: <204748.patch.67814e545ae9@nixpkgs.nixlore.dev>
References: <204748@nixpkgs.nixlore.dev> <204748.patch.67814e545ae9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/204748#discussion_r1286398716
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/ucblogo/default.nix b/pkgs/development/interpreters/ucblogo/default.nix
> @@ -0,0 +1,39 @@
> [...]
> +, fetchFromGitHub
> +, gtk3
> +, lib
> +}:
> +stdenv.mkDerivation {
> +  pname = "ucblogo";
> +  version = "6.2.2";
> +  src = fetchFromGitHub {

```suggestion
  version = "6.2.2";

  src = fetchFromGitHub {
```
