From: "PedroHLC" <PedroHLC@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] waynergy: init at 0.0.13
Date: Tue, 18 Oct 2022 12:42:46 +0000
Message-ID: <196478.rc998157362@nixpkgs.nixlore.dev>
In-Reply-To: <196478.patch.b4cce939b66b@nixpkgs.nixlore.dev>
References: <196478@nixpkgs.nixlore.dev> <196478.patch.b4cce939b66b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/196478#discussion_r998157362
X-GitHub-Login: PedroHLC
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/wayland/waynergy/default.nix b/pkgs/tools/wayland/waynergy/default.nix
> @@ -0,0 +1,37 @@
> [...]
> +stdenv.mkDerivation rec {
> +  pname = "waynergy";
> +  version = "0.0.13";
> +
> +  src = fetchFromGitHub {
> +    owner = "r-c-f";
> +    repo = "waynergy";
> +    rev = "refs/tags/v${version}";

```suggestion
    rev = "v${version}";
```
