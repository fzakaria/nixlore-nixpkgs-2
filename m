From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gmni{,srv}: init at 2021-03-26
Date: Tue, 30 Mar 2021 12:29:48 +0000
Message-ID: <118056.rc604050626@nixpkgs.nixlore.dev>
In-Reply-To: <118056.patch.b79f866f8831@nixpkgs.nixlore.dev>
References: <118056@nixpkgs.nixlore.dev> <118056.patch.b79f866f8831@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118056#discussion_r604050626
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/gemini/gmnisrv/default.nix b/pkgs/servers/gemini/gmnisrv/default.nix
> @@ -0,0 +1,22 @@
> [...]
> +    repo = "gmnisrv";
> +    rev = "f23ec10a6d66c574bbf718c4b10f2cf91ea8daef";
> +    sha256 = "1n0iiz6gd3dmv1r7i6437zmrv0vim69fc0haqfvagd4y20hy5s8z";
> +  };
> +  MIMEDB = "${mailcap}/etc/mime.types";
> +  nativeBuildInputs = [ pkg-config ];
> +  buildInputs = [ openssl mailcap scdoc ];
> +  meta = with lib; {

```suggestion
  buildInputs = [ openssl mailcap scdoc ];

  meta = with lib; {
```
