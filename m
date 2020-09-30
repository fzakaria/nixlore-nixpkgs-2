From: "aaronjanse" <aaronjanse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/22] buildRustPackage: support custom targets
Date: Wed, 30 Sep 2020 21:45:12 +0000
Message-ID: <95542.rc497818890@nixpkgs.nixlore.dev>
In-Reply-To: <95542.rc492472291@nixpkgs.nixlore.dev>
References: <95542@nixpkgs.nixlore.dev> <95542.rc492472291@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95542#discussion_r497818890
X-GitHub-Login: aaronjanse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/rust/sysroot/Cargo.lock b/pkgs/build-support/rust/sysroot/Cargo.lock
> @@ -0,0 +1,20 @@
> +[[package]]
> +name = "alloc"
> +version = "0.0.0"
> +dependencies = ["compiler_builtins", "core"]
> +
> +[[package]]
> +name = "compiler_builtins"
> +version = "0.1.32"

I'm not sure :-/
