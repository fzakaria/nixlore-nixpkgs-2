From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] tuxedo-rs: init at 0.2.2
Date: Sat, 23 Sep 2023 06:48:48 +0000
Message-ID: <231384.rc1334932944@nixpkgs.nixlore.dev>
In-Reply-To: <231384.patch.c9e2bc6920c0@nixpkgs.nixlore.dev>
References: <231384@nixpkgs.nixlore.dev> <231384.patch.c9e2bc6920c0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/231384#discussion_r1334932944
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/tailor-gui/default.nix b/pkgs/os-specific/linux/tailor-gui/default.nix
> @@ -0,0 +1,69 @@
> [...]
> +  };
> +
> +  sourceRoot = "source/tailor_gui";
> +
> +  name = "tailor_gui";
> +
> +  # NOTE: OfBorg doesn't like importTOML from a subdirectory
> +  version = "0.2.1";

That would be IFD
