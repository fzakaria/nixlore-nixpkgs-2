From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] move-cli: init at unstable-2022-08-28
Date: Sun, 04 Sep 2022 11:23:09 +0000
Message-ID: <188655.rc962296483@nixpkgs.nixlore.dev>
In-Reply-To: <188655.patch.aacd726dc8c4@nixpkgs.nixlore.dev>
References: <188655@nixpkgs.nixlore.dev> <188655.patch.aacd726dc8c4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/188655#discussion_r962296483
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/move/move-cli/default.nix b/pkgs/development/tools/move/move-cli/default.nix
> @@ -0,0 +1,125 @@
> [...]
> +          rev = "bc57bf2df7aee3f639ec670af5c6ff5341d89a9d";
> +          sha256 = "sha256-4BCwDTfdH8TTeF+zJyea3WsoU0YGgGSS1B3FxEZ6Ulk=";
> +        };
> +
> +        cargoSha256 = "sha256-BTbChMtwSD5GIHLXUaEMlk3PMMh7jgR9yWk2W4J4El8=";
> +
> +        nativeBuildInputs = [ pkg-config ];
> +        buildInputs = [ openssl zlib git ] ++ (lib.optionals stdenv.isDarwin ([

```suggestion
        buildInputs = [ openssl zlib git ]
          ++ lib.optionals stdenv.isDarwin ([
```
