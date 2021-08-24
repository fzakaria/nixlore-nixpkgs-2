From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ccache: 4.3 -> 4.4
Date: Tue, 24 Aug 2021 09:07:01 +0000
Message-ID: <135527.rc694664177@nixpkgs.nixlore.dev>
In-Reply-To: <135527.rc694652299@nixpkgs.nixlore.dev>
References: <135527@nixpkgs.nixlore.dev> <135527.rc694652299@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/135527#discussion_r694664177
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/misc/ccache/default.nix b/pkgs/development/tools/misc/ccache/default.nix
> @@ -5,6 +5,7 @@
>  , substituteAll
>  , binutils
>  , asciidoc

Ah, good point! I completely missed the fact it's a replacement. Tweaked `pkgs/top-level/all-packages.nix` and `nativeInputs` on top of your suggestion. Thank you!
