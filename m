From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libgudev: support cross-compilation by disabling introspection and vala
Date: Fri, 21 May 2021 23:13:49 +0000
Message-ID: <123936.rc637293395@nixpkgs.nixlore.dev>
In-Reply-To: <123936.patch.05aa68850cc5@nixpkgs.nixlore.dev>
References: <123936@nixpkgs.nixlore.dev> <123936.patch.05aa68850cc5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123936#discussion_r637293395
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libgudev/default.nix b/pkgs/development/libraries/libgudev/default.nix
> @@ -6,8 +6,10 @@
>  , udev
>  , glib
>  , gobject-introspection
> +, withIntrospection ? stdenv.buildPlatform == stdenv.hostPlatform

The rest of the changes could be removed now.
