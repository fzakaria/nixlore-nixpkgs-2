From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ruffle: init at nightly-2020-11-30
Date: Mon, 30 Nov 2020 15:05:36 +0000
Message-ID: <105433.rc532664274@nixpkgs.nixlore.dev>
In-Reply-To: <105433.patch.4aa4333504ab@nixpkgs.nixlore.dev>
References: <105433@nixpkgs.nixlore.dev> <105433.patch.4aa4333504ab@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105433#discussion_r532664274
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/emulators/ruffle/default.nix b/pkgs/misc/emulators/ruffle/default.nix
> @@ -0,0 +1,48 @@
> [...]
> +    owner = "ruffle-rs";
> +    repo = pname;
> +    rev = version;
> +    sha256 = "0z54swzy47laq3smficd3dyrs2zdi3cj2kb0b4hppjxpkkhiw4x0";
> +  };
> +
> +  nativeBuildInputs = [
> +    pkgconfig

```suggestion
    pkg-config
```
