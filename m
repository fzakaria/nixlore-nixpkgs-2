From: "figsoda" <figsoda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cargo-spellcheck: init at 0.8.13
Date: Sun, 19 Sep 2021 01:13:43 +0000
Message-ID: <138458.rc711663837@nixpkgs.nixlore.dev>
In-Reply-To: <138458.patch.f13c1d948a41@nixpkgs.nixlore.dev>
References: <138458@nixpkgs.nixlore.dev> <138458.patch.f13c1d948a41@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/138458#discussion_r711663837
X-GitHub-Login: figsoda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/rust/cargo-spellcheck/default.nix b/pkgs/development/tools/rust/cargo-spellcheck/default.nix
> @@ -0,0 +1,40 @@
> [...]
> +
> +  checkFlags = [
> +    "--skip checker::hunspell::tests::hunspell_binding_is_sane"
> +  ];
> +
> +  nativeBuildInputs = [ pkg-config rustfmt ];
> +  buildInputs = [ hunspell libclang ];
> +

hunspell comes bundled with the cargo dependency
```suggestion
```
