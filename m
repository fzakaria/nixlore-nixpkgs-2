From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pinta: 1.7.1 -> 2.0
Date: Mon, 03 Jan 2022 22:16:17 +0000
Message-ID: <153364.c1004395189@nixpkgs.nixlore.dev>
In-Reply-To: <153364@nixpkgs.nixlore.dev>
References: <153364@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153364#issuecomment-1004395189
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Wrapping is expected to occur in `fixupPhase`. It does not have all variables fully populated in `installPhase` yet, which is where [`buildDotnetModule` uses them](https://github.com/NixOS/nixpkgs/blob/7db30a6749ded6d660317fbea5422c379089b8d8/pkgs/build-support/build-dotnet-module/default.nix#L246). The missing icons are because `GDK_PIXBUF_MODULE_FILE` is not yet set.

CC @IvarWithoutBones.
