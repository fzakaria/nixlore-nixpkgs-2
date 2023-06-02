From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] blink: init at 1.0.0
Date: Fri, 02 Jun 2023 19:06:16 +0000
Message-ID: <226381.rc1214723684@nixpkgs.nixlore.dev>
In-Reply-To: <226381.patch.d9ab7b1b652d@nixpkgs.nixlore.dev>
References: <226381@nixpkgs.nixlore.dev> <226381.patch.d9ab7b1b652d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/226381#discussion_r1214723684
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/emulators/blink/default.nix b/pkgs/applications/emulators/blink/default.nix
> @@ -0,0 +1,26 @@
> [...]
> +
> +stdenv.mkDerivation rec {
> +  pname = "blink";
> +  version = "0.9.2";
> +
> +  src = fetchFromGitHub {
> +    owner = "jart";
> +    repo = pname;

```suggestion
    repo = "blink";
```
