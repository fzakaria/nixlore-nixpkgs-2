From: "majiru" <majiru@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] alire: init at 1.2.2
Date: Sat, 22 Jul 2023 01:57:17 +0000
Message-ID: <244743.rc1271217181@nixpkgs.nixlore.dev>
In-Reply-To: <244743.patch.aed9b5f4eebc@nixpkgs.nixlore.dev>
References: <244743@nixpkgs.nixlore.dev> <244743.patch.aed9b5f4eebc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/244743#discussion_r1271217181
X-GitHub-Login: majiru
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/build-managers/alire/default.nix b/pkgs/development/tools/build-managers/alire/default.nix
> @@ -0,0 +1,34 @@
> [...]
> +stdenv.mkDerivation rec {
> +  pname = "alire";
> +  version = "1.2.2";
> +
> +  src = fetchFromGitHub {
> +    owner = "alire-project";
> +    repo = "alire";
> +    rev = "v${version}";

```suggestion
    rev = "v${finalAttrs.version}";
```
