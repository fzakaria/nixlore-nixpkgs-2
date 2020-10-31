From: "cole-h" <cole-h@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zoxide: 0.4.3 -> 0.5.0
Date: Sat, 31 Oct 2020 02:02:17 +0000
Message-ID: <102180.rc515442789@nixpkgs.nixlore.dev>
In-Reply-To: <102180.rc515396933@nixpkgs.nixlore.dev>
References: <102180@nixpkgs.nixlore.dev> <102180.rc515396933@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102180#discussion_r515442789
X-GitHub-Login: cole-h
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/zoxide/default.nix b/pkgs/tools/misc/zoxide/default.nix
> @@ -3,9 +3,17 @@
>  , rustPlatform
>  , withFzf ? true
>  , fzf
> +

It's cosmetic, yes, but I prefer the extra separation (even though there is already a comment describing the separation).
