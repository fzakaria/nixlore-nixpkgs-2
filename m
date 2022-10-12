From: "ajs124" <ajs124@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libcpuid: 0.5.1 -> 0.6.0
Date: Wed, 12 Oct 2022 23:29:34 +0000
Message-ID: <195312.rc993979389@nixpkgs.nixlore.dev>
In-Reply-To: <195312.patch.7f3ecd1f1e8a@nixpkgs.nixlore.dev>
References: <195312@nixpkgs.nixlore.dev> <195312.patch.7f3ecd1f1e8a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/195312#discussion_r993979389
X-GitHub-Login: ajs124
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/libcpuid/default.nix b/pkgs/tools/misc/libcpuid/default.nix
> @@ -1,27 +1,16 @@
> [...]
> -    (fetchpatch {
> -      name = "use-popcount-from-libc.patch";
> -      url = "https://github.com/anrieff/libcpuid/commit/1acaf9980b55ae180cc08db218b9face28202519.patch";
> -      sha256 = "0lvsv9baq0sria1f1ncn1b2783js29lfs5fv8milp54pg1wd5b7q";
> -    })
> -  ];
> -
>    nativeBuildInputs = [ autoreconfHook ];

Is this still needed, if we're not patching anymore?
