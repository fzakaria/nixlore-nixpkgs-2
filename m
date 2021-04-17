From: "evils" <evils@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] plover.dev-with-plugins: init
Date: Sat, 17 Apr 2021 12:42:40 +0000
Message-ID: <119702.rc615250985@nixpkgs.nixlore.dev>
In-Reply-To: <119702.patch.125ef20bb0b6@nixpkgs.nixlore.dev>
References: <119702@nixpkgs.nixlore.dev> <119702.patch.125ef20bb0b6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119702#discussion_r615250985
X-GitHub-Login: evils
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/plover/default.nix b/pkgs/applications/misc/plover/default.nix
> @@ -24,32 +29,78 @@
> [...]
> +    src = fetchFromGitHub rec {
> +      owner = "benoit-pierre";
> +      repo = "plover_plugins_manager";
> +      rev = "${repo}-${version}";
> +      sha256 = "1q4y3dl0p1yz9q2jb6hkhdskhbci7bfwgs5fvm8i09r011j0bghr";
> +    };
> +
> +    patches = [ ./plugins_manager.patch ];

without the patch plugins can't be managed
