From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/22] buildRustPackage: support custom targets
Date: Fri, 16 Oct 2020 15:21:00 +0000
Message-ID: <95542.rc506538321@nixpkgs.nixlore.dev>
In-Reply-To: <95542.rc492472291@nixpkgs.nixlore.dev>
References: <95542@nixpkgs.nixlore.dev> <95542.rc492472291@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95542#discussion_r506538321
X-GitHub-Login: Ericson2314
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

Do you have a plan for this? Writing that script sounds non-trivial to me!
