From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnudatalanguage: fix build on aarch64-darwin
Date: Tue, 11 Oct 2022 07:38:08 +0000
Message-ID: <194964.rc991919792@nixpkgs.nixlore.dev>
In-Reply-To: <194964.rc991713439@nixpkgs.nixlore.dev>
References: <194964@nixpkgs.nixlore.dev> <194964.rc991713439@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194964#discussion_r991919792
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/plplot/default.nix b/pkgs/development/libraries/plplot/default.nix
> @@ -3,13 +3,14 @@
> [...]
> +, Cocoa
>  , enableXWin ? false
>  , libX11
>  }:
>  
>  let
> -  wxWidgets = (if stdenv.isDarwin then wxmac else wxGTK31);
> +  wxWidgets = wxGTK32;

Done.
