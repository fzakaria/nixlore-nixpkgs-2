From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fteqw: init at unstable-2022-08-09
Date: Mon, 03 Oct 2022 20:25:39 +0000
Message-ID: <185825.rc986190271@nixpkgs.nixlore.dev>
In-Reply-To: <185825.patch.3b6038061197@nixpkgs.nixlore.dev>
References: <185825@nixpkgs.nixlore.dev> <185825.patch.3b6038061197@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/185825#discussion_r986190271
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/fteqw/default.nix b/pkgs/games/fteqw/default.nix
> @@ -0,0 +1,107 @@
> [...]
> +    releaseFile = "fteqw-sv";
> +    buildFlags = [ "sv-rel" ];
> +    buildInputs = with pkgs; [
> +      gnutls zlib
> +    ];
> +    nativeBuildInputs = with pkgs; [
> +      gnutls.dev pkg-config zlib.dev
> +    ];

```suggestion
    nativeBuildInputs = with pkgs; [
      pkg-config
    ];
```
