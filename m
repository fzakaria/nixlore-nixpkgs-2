From: "syberant" <syberant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gitoxide: 0.19.0 -> 0.20.0
Date: Tue, 31 Jan 2023 09:27:02 +0000
Message-ID: <210498.rc1091661130@nixpkgs.nixlore.dev>
In-Reply-To: <210498.patch.7562d276f85b@nixpkgs.nixlore.dev>
References: <210498@nixpkgs.nixlore.dev> <210498.patch.7562d276f85b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/210498#discussion_r1091661130
X-GitHub-Login: syberant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/version-management/gitoxide/default.nix b/pkgs/applications/version-management/gitoxide/default.nix
> @@ -4,29 +4,27 @@
>  , cmake
>  , pkg-config
>  , stdenv
> -, libiconv
> -, Security
> -, SystemConfiguration

We're still using these for darwin in the `buildInputs` (at least until someone can properly verify that `gitoxide` works without), so we shouldn't delete them. OfBorg is failing on this. (Sorry for being unclear earlier)
