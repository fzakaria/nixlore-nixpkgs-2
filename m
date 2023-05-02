From: "benwis" <benwis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cargo-leptos: init at 0.1.8
Date: Tue, 02 May 2023 20:26:26 +0000
Message-ID: <215400.rc1183018282@nixpkgs.nixlore.dev>
In-Reply-To: <215400.rc1182466498@nixpkgs.nixlore.dev>
References: <215400@nixpkgs.nixlore.dev> <215400.rc1182466498@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/215400#discussion_r1183018282
X-GitHub-Login: benwis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/rust/cargo-leptos/default.nix b/pkgs/development/tools/rust/cargo-leptos/default.nix
> @@ -0,0 +1,31 @@
> [...]
> +  ];
> +
> +  doCheck = false; # integration tests depend on changing cargo config
> +
> +  meta = with lib; {
> +    description = "A build tool for the Leptos web framework";
> +    homepage = "https://github.com/leptos-rs/cargo-leptos";
> +    changelog = "https://github.com/leptos-rs/cargo-leptos/blob/v${version}/CHANGELOG.md";

Yes, this is a failure to get them to implement one. I will delete that line
