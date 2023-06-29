From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qrscan: init at 0.1.9
Date: Thu, 29 Jun 2023 10:38:47 +0000
Message-ID: <240496.rc1246450103@nixpkgs.nixlore.dev>
In-Reply-To: <240496.patch.ee5bca381eb0@nixpkgs.nixlore.dev>
References: <240496@nixpkgs.nixlore.dev> <240496.patch.ee5bca381eb0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/240496#discussion_r1246450103
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/qrscan/default.nix b/pkgs/tools/misc/qrscan/default.nix
> @@ -0,0 +1,40 @@
> [...]
> +  ];
> +
> +  cargoPatches = [
> +    # half 2.3.1 requires rustc 1.70 or newer, but we're using 1.69
> +    ./cargo.lock.patch
> +  ];
> +
> +  cargoHash = "sha256-tjv6BzVeMIFC8+9CKxJ8ZpFGvMRCdfVKt4KcCkwQ04U=";

rustc v1.70 is landed in nixos-unstable, so this isn't needed anymore :)

```suggestion
  cargoHash = "sha256-P40IwFRtEQp6BGRgmt1x3UXtAKtWaMjR3kqhYq+p7wQ=";
```
