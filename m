From: "oxalica" <oxalica@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ra-multiplex: init at 0.2.2
Date: Tue, 27 Jun 2023 04:12:59 +0000
Message-ID: <239157.rc1243118616@nixpkgs.nixlore.dev>
In-Reply-To: <239157.patch.36625c84a76a@nixpkgs.nixlore.dev>
References: <239157@nixpkgs.nixlore.dev> <239157.patch.36625c84a76a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/239157#discussion_r1243118616
X-GitHub-Login: oxalica
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/rust/ra-multiplex/default.nix b/pkgs/development/tools/rust/ra-multiplex/default.nix
> @@ -0,0 +1,47 @@
> [...]
> +  version = "0.2.2";
> +  cargoSha256 = "sha256-Z0ul50LeSb3qhdfuvRYvNAExtfH8y2+IkKLtqtlaL9E=";
> +
> +  src = fetchFromGitHub {
> +    owner = "pr2502";
> +    repo = "ra-multiplex";
> +    rev = "dcb5f83890cb91016b0a1590cc1b732606bb6ec1";
> +    sha256 = "sha256-Hf4Gj9eXEP4gXiqNV4Jq0oiGLX3DtDF9At1feEZ+bUE=";

No need to dup hash algorithm names.
```suggestion
    hash = "sha256-Hf4Gj9eXEP4gXiqNV4Jq0oiGLX3DtDF9At1feEZ+bUE=";
```
