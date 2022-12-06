From: "figsoda" <figsoda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cargo-public-api: 0.24.0 -> 0.24.1
Date: Tue, 06 Dec 2022 15:49:39 +0000
Message-ID: <204667.rc1041147538@nixpkgs.nixlore.dev>
In-Reply-To: <204667.rc1040153599@nixpkgs.nixlore.dev>
References: <204667@nixpkgs.nixlore.dev> <204667.rc1040153599@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/204667#discussion_r1041147538
X-GitHub-Login: figsoda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/rust/cargo-public-api/default.nix b/pkgs/development/tools/rust/cargo-public-api/default.nix
> @@ -8,11 +8,11 @@
> [...]
>  
>    src = fetchCrate {
>      inherit pname version;
> -    sha256 = "sha256-6PAOyZmaqsHHyzS9sI591tnAi3/kwRlQR4K4iZJmR5Q=";
> +    sha256 = "sha256-xXwJ6MXnSgqIQ5IuqfDm/TUXgkppKCPG3TB7veza/H8=";
>    };
>  
>    cargoSha256 = "sha256-wWSVpWmD1ZItXgH5q0u16oBQ+d4wKjg+pvt/ZlgiWBg=";

I think you need to remove the hash and try to build again. ofborg is failing on both linux and darwin due to hash mismatches so I doubt this is platform dependent
