From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mangohud: statically link spdlog
Date: Wed, 03 Aug 2022 15:28:30 +0000
Message-ID: <185016.rc936805602@nixpkgs.nixlore.dev>
In-Reply-To: <185016.patch.2d6481a4fd35@nixpkgs.nixlore.dev>
References: <185016@nixpkgs.nixlore.dev> <185016.patch.2d6481a4fd35@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/185016#discussion_r936805602
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/graphics/mangohud/default.nix b/pkgs/tools/graphics/mangohud/default.nix
> @@ -51,6 +50,21 @@ let
>        hash = "sha256-bQC0QmkLalxdj4mDEdqvvOFtNwz2T1MpTDuMXGYeQ18=";
>      };
>    };
> +
> +  # Derived from subprojects/spdlog.wrap

There should be a comment explaining why we choose to build these components from source. I didn't know about this and ignorantly added spdlog the normal way as a dependency.
