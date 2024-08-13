From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/24] funkin: init at 0.4.1
Date: Tue, 13 Aug 2024 12:38:28 +0000
Message-ID: <163583.rc1715222846@nixpkgs.nixlore.dev>
In-Reply-To: <163583.rc1714461924@nixpkgs.nixlore.dev>
References: <163583@nixpkgs.nixlore.dev> <163583.rc1714461924@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/163583#discussion_r1715222846
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/haxe/override_haxe_lib_from_hmm.nix b/pkgs/build-support/haxe/override_haxe_lib_from_hmm.nix
> @@ -0,0 +1,103 @@
> [...]
> +  hmm_file ? null,
> +  hashes_attrset ? null,
> +  hashes_file ? null,
> +  packages,
> +}:
> +
> +assert lib.xor (hmm_attrset != null) (hmm_file != null);
> +assert lib.xor (hashes_attrset != null) (hashes_file != null);

Thanks! I'll continue to review.
