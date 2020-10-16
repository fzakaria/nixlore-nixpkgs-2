From: "aaronjanse" <aaronjanse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/22] buildRustPackage: support custom targets
Date: Fri, 16 Oct 2020 21:30:40 +0000
Message-ID: <95542.rc506729894@nixpkgs.nixlore.dev>
In-Reply-To: <95542.rc492472291@nixpkgs.nixlore.dev>
References: <95542@nixpkgs.nixlore.dev> <95542.rc492472291@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95542#discussion_r506729894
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

I don't have a plan for updating the version numbers in Cargo.toml, but I plan to at least write an update script to generate the Cargo.lock from the Python script (using Cargo)

Speaking of which, is there some place I should put my name so I'm notified when there are `build-support/rust` PRs in Nixpkgs? That would make it easier for me to maintain the sysroot code :-)
