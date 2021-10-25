From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] scala-cli: init at 0.0.7
Date: Mon, 25 Oct 2021 13:30:40 +0000
Message-ID: <142850.rc735601159@nixpkgs.nixlore.dev>
In-Reply-To: <142850.patch.49193f4ad3b5@nixpkgs.nixlore.dev>
References: <142850@nixpkgs.nixlore.dev> <142850.patch.49193f4ad3b5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142850#discussion_r735601159
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/build-managers/scala-cli/default.nix b/pkgs/development/tools/build-managers/scala-cli/default.nix
> @@ -0,0 +1,63 @@
> [...]
> +    x86_64-linux = {
> +      asset = "scala-cli-x86_64-pc-linux.gz";
> +      sha256 = "1xdkvjfw550lpjw5fsrv7mbnx5i8ix8lrxcd31yipm8p9g4vjcdn";
> +    };
> +  };
> +in
> +stdenv.mkDerivation {
> +  name = "scala-cli";

```suggestion
  pname = "scala-cli";
```
