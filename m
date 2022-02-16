From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] probe-rs-cli: init 0.12.0
Date: Wed, 16 Feb 2022 13:04:57 +0000
Message-ID: <160250.rc807937526@nixpkgs.nixlore.dev>
In-Reply-To: <160250.patch.ea8a687c3ef3@nixpkgs.nixlore.dev>
References: <160250@nixpkgs.nixlore.dev> <160250.patch.ea8a687c3ef3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/160250#discussion_r807937526
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/rust/probe-rs-cli/default.nix b/pkgs/development/tools/rust/probe-rs-cli/default.nix
> @@ -0,0 +1,28 @@
> [...]
> +
> +  cargoSha256 = "sha256-aXSJMSGNl2fzob1j/qiPHHZLisYQeU1gUO5cYbzSHYA=";
> +
> +  nativeBuildInputs = [ pkg-config ];
> +  buildInputs = [ libusb1 ] ++ lib.optionals stdenv.isDarwin [ AppKit ];
> +
> +  meta = with lib; {
> +    description = "A cli for on chip debugging and flashing of ARM chips.";

```suggestion
    description = "CLI tool for on-chip debugging and flashing of ARM chips";
```

see https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#submitting-changes
