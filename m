From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fatcat: init at 1.1.1
Date: Thu, 06 Jul 2023 21:05:45 +0000
Message-ID: <220480.rc1254918843@nixpkgs.nixlore.dev>
In-Reply-To: <220480.patch.42657b37b8bb@nixpkgs.nixlore.dev>
References: <220480@nixpkgs.nixlore.dev> <220480.patch.42657b37b8bb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/220480#discussion_r1254918843
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/fatcat/default.nix b/pkgs/development/tools/fatcat/default.nix
> @@ -0,0 +1,33 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "Gregwar";
> +    repo = "fatcat";
> +    rev = "v${version}";
> +    hash = "sha256-/iGNVP7Bz/UZAR+dFxAKMKM9jm07h0x0F3VGpdxlHdk=";
> +  };
> +
> +  buildInputs = [

```suggestion
  nativeBuildInputs = [
```
