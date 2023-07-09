From: "tjni" <tjni@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] capnproto-rust: 0.17.1 -> 0.17.2
Date: Sun, 09 Jul 2023 04:47:21 +0000
Message-ID: <242392.rc1257412070@nixpkgs.nixlore.dev>
In-Reply-To: <242392.patch.4d462ed57210@nixpkgs.nixlore.dev>
References: <242392@nixpkgs.nixlore.dev> <242392.patch.4d462ed57210@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/242392#discussion_r1257412070
X-GitHub-Login: tjni
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/capnproto-rust/default.nix b/pkgs/development/tools/capnproto-rust/default.nix
> @@ -6,15 +6,20 @@
> [...]
> -  version = "0.17.1";
> +  version = "0.17.2";
>  
>    src = fetchCrate {
>      crateName = "capnpc";
>      inherit version;
> -    sha256 = "sha256-7RfJUYV3X9w0FALP3pbhmeIqrWLqlgr4oNvPnBc+RY8=";
> +    sha256 = "sha256-WVjXVLVoTCAtA8a6+zaX4itAaPCWb2c0trtSsxBopO4=";

Nit: This is just a personal preference, but since we are already using `cargoHash` (instead of `cargoSha256`) and SRI hashes everywhere, would it be possible to change `sha256 =` to `hash =`?
