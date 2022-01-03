From: "markuskowa" <markuskowa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] t-rex: init at 0.14.2
Date: Mon, 03 Jan 2022 07:53:10 +0000
Message-ID: <153242.rc777329432@nixpkgs.nixlore.dev>
In-Reply-To: <153242.patch.19cbe5c41c12@nixpkgs.nixlore.dev>
References: <153242@nixpkgs.nixlore.dev> <153242.patch.19cbe5c41c12@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153242#discussion_r777329432
X-GitHub-Login: markuskowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/t-rex/default.nix b/pkgs/servers/t-rex/default.nix
> @@ -0,0 +1,27 @@
> [...]
> +  cargoHash = "sha256-k10DjLJCJLqjmtEED5pwQDt3mOiey89UYC36lG+3AmM=";
> +
> +  nativeBuildInputs = [ pkg-config ];
> +
> +  buildInputs = [ gdal openssl ] ++ lib.optional stdenv.isDarwin Security;
> +
> +  meta = with lib; {
> +    description = "t-rex vector tile server";

```suggestion
    description = "Vector tile server specialized on publishing MVT tiles";
```
