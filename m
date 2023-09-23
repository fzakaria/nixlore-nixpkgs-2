From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] tuxedo-rs: init at 0.2.2
Date: Sat, 23 Sep 2023 06:44:33 +0000
Message-ID: <231384.rc1334932524@nixpkgs.nixlore.dev>
In-Reply-To: <231384.patch.c9e2bc6920c0@nixpkgs.nixlore.dev>
References: <231384@nixpkgs.nixlore.dev> <231384.patch.c9e2bc6920c0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/231384#discussion_r1334932524
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/tailor-gui/default.nix b/pkgs/os-specific/linux/tailor-gui/default.nix
> @@ -0,0 +1,69 @@
> [...]
> +    repo = "tuxedo-rs";
> +    rev = "f356f05d8fe40de3c5121c11a5a9b37047501440";
> +    hash = "sha256-RVauCQn8T6q+c7z0nYGtxdV/89IWAGSsqHL2xm0OTgI=";
> +  };
> +
> +  sourceRoot = "source/tailor_gui";
> +
> +  name = "tailor_gui";

should be pname
