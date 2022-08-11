From: "eddyb" <eddyb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rustup: also patch binaries in libexec
Date: Thu, 11 Aug 2022 08:16:29 +0000
Message-ID: <186059.rc943215875@nixpkgs.nixlore.dev>
In-Reply-To: <186059.patch.56a690d7fb6d@nixpkgs.nixlore.dev>
References: <186059@nixpkgs.nixlore.dev> <186059.patch.56a690d7fb6d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/186059#discussion_r943215875
X-GitHub-Login: eddyb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/rust/rustup/0001-dynamically-patchelf-binaries.patch b/pkgs/development/tools/rust/rustup/0001-dynamically-patchelf-binaries.patch
> @@ -1,22 +1,25 @@
> +diff --git a/flake.lock b/flake.lock
> +new file mode 100644
> +index 00000000..e69de29b

Is this expected/necessary?
