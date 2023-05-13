From: "bobvanderlinden" <bobvanderlinden@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] espanso: 0.7.3 -> 2.1.8
Date: Sat, 13 May 2023 18:41:14 +0000
Message-ID: <231062.rc1193024423@nixpkgs.nixlore.dev>
In-Reply-To: <231062.rc1192476480@nixpkgs.nixlore.dev>
References: <231062@nixpkgs.nixlore.dev> <231062.rc1192476480@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/231062#discussion_r1193024423
X-GitHub-Login: bobvanderlinden
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/office/espanso/default.nix b/pkgs/applications/office/espanso/default.nix
> @@ -3,67 +3,116 @@
> [...]
>  , makeWrapper
>  , stdenv
>  , AppKit
>  , Cocoa
>  , Foundation
> +, IOKit
> +, Kernel
> +, waylandSupport ? false

I've gone for x11Support, as there seemed to be more cases in nixpkgs where this was used already.
