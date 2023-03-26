From: "figsoda" <figsoda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rust-hypervisor-firmware: init at 0.4.2
Date: Sun, 26 Mar 2023 22:50:17 +0000
Message-ID: <223168.rc1148664160@nixpkgs.nixlore.dev>
In-Reply-To: <223168.patch.5cc9cef25d20@nixpkgs.nixlore.dev>
References: <223168@nixpkgs.nixlore.dev> <223168.patch.5cc9cef25d20@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/223168#discussion_r1148664160
X-GitHub-Login: figsoda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/virtualization/rust-hypervisor-firmware/default.nix b/pkgs/applications/virtualization/rust-hypervisor-firmware/default.nix
> @@ -0,0 +1,61 @@
> [...]
> +    repo = pname;
> +    rev = version;
> +    sha256 = "sha256-hKk5pcop8rb5Q+IVchcl+XhMc3DCBBPn5P+AkAb9XxI=";
> +  };
> +
> +  cargoSha256 = "sha256-edi6/Md6KebKM3wHArZe1htUCg0/BqMVZKA4xEH25GI=";
> +
> +  CARGO_BUILD_TARGET = target;

does this do anything? the builder uses `--target` which IIRC takes precedence
