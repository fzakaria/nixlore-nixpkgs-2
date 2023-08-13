From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gst123: init at 0.4.1
Date: Sun, 13 Aug 2023 15:30:25 +0000
Message-ID: <248105.rc1292812062@nixpkgs.nixlore.dev>
In-Reply-To: <248105.rc1292685985@nixpkgs.nixlore.dev>
References: <248105@nixpkgs.nixlore.dev> <248105.rc1292685985@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/248105#discussion_r1292812062
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/gst123/default.nix b/pkgs/applications/audio/gst123/default.nix
> @@ -0,0 +1,50 @@
> [...]
> +, pkg-config
> +, wrapGAppsHook
> +, gst_all_1
> +, gtk3
> +, ncurses
> +}:
> +
> +stdenv.mkDerivation rec {

I did that with "newcomers" plenty of times before and everything went well... why it would be an issue now?
I think that since we don't have strict rules on how to write a correct derivation, it's up to maintainers to give directions. If maintainers do not agree between each other, that's another problem and I think it should not be exposed here.
