From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cargo-nextest: init at 0.9.9
Date: Thu, 10 Mar 2022 23:03:40 +0000
Message-ID: <163126.rc824248376@nixpkgs.nixlore.dev>
In-Reply-To: <163126.patch.ee0a3c0f32bf@nixpkgs.nixlore.dev>
References: <163126@nixpkgs.nixlore.dev> <163126.patch.ee0a3c0f32bf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/163126#discussion_r824248376
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/rust/cargo-nextest/default.nix b/pkgs/development/tools/rust/cargo-nextest/default.nix
> @@ -0,0 +1,43 @@
> [...]
> +  ];
> +
> +  doCheck = true;
> +
> +  meta = with lib; {
> +    description = "A next-generation test runner for Rust.";
> +    homepage = "https://nexte.st";
> +    license = with licenses; [ mit asl20 ];

See https://github.com/nextest-rs/nextest#license

```suggestion
    license = with licenses; [ mit /* or */ asl20 ];
```
