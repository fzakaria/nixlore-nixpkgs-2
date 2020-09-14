From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] power-profiles-daemon: init at 0.1, add service module
Date: Mon, 14 Sep 2020 12:39:43 +0000
Message-ID: <97972.rc487879162@nixpkgs.nixlore.dev>
In-Reply-To: <97972.patch.9a3190a960b9@nixpkgs.nixlore.dev>
References: <97972@nixpkgs.nixlore.dev> <97972.patch.9a3190a960b9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97972#discussion_r487879162
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/power-profiles-daemon/default.nix b/pkgs/os-specific/linux/power-profiles-daemon/default.nix
> @@ -0,0 +1,68 @@
> [...]
> +    owner = "hadess";
> +    repo = "power-profiles-daemon";
> +    rev = version;
> +    sha256 = "012w3aryw5d43dr9jj5i6wy2a0n21jidr4ggs9ix7d4z9byr175w";
> +  };
> +
> +  nativeBuildInputs = [
> +    pkgconfig

Drop some aliases:

```suggestion
    pkg-config
```
