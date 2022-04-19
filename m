From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] uasm: fix compilation on darwin; _7zz: cross-compilation fixes
Date: Tue, 19 Apr 2022 11:55:26 +0000
Message-ID: <169232.rc852962365@nixpkgs.nixlore.dev>
In-Reply-To: <169232.patch.21a40059dd8d@nixpkgs.nixlore.dev>
References: <169232@nixpkgs.nixlore.dev> <169232.patch.21a40059dd8d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/169232#discussion_r852962365
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/archivers/7zz/default.nix b/pkgs/tools/archivers/7zz/default.nix
> @@ -2,23 +2,27 @@
>  , lib
>  , fetchurl
>  
> +  # Only used for x86/x86_64

It is very likely that the comment will be forgotten to be updated when something update the condition changes.
