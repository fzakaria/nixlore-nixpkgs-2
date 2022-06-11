From: "legendofmiracles" <legendofmiracles@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hoard: init at 1.0.1
Date: Sat, 11 Jun 2022 12:48:53 +0000
Message-ID: <177275.rc895023051@nixpkgs.nixlore.dev>
In-Reply-To: <177275.patch.e329b995f260@nixpkgs.nixlore.dev>
References: <177275@nixpkgs.nixlore.dev> <177275.patch.e329b995f260@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/177275#discussion_r895023051
X-GitHub-Login: legendofmiracles
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/hoard/default.nix b/pkgs/tools/misc/hoard/default.nix
> @@ -0,0 +1,27 @@
> [...]
> +  buildInputs = [ ncurses openssl ] ++ lib.optional stdenv.isDarwin Security;
> +
> +  nativeBuildInputs = [ pkg-config ];
> +
> +  cargoSha256 = "sha256-c60yxbZG258R5iH6x0LhipbyXal/kDxddEzTfl82hCE=";
> +
> +  meta = with lib; {
> +    description = "Cli command organizer written in rust";

```suggestion
    description = "CLI command organizer written in rust";
```
