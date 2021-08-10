From: "mkg20001" <mkg20001@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] yt-dlp: init at 2021.07.21
Date: Tue, 10 Aug 2021 04:49:22 +0000
Message-ID: <131110.rc685687420@nixpkgs.nixlore.dev>
In-Reply-To: <131110.rc676663728@nixpkgs.nixlore.dev>
References: <131110@nixpkgs.nixlore.dev> <131110.rc676663728@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/131110#discussion_r685687420
X-GitHub-Login: mkg20001
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/yt-dlp/default.nix b/pkgs/tools/misc/yt-dlp/default.nix
> @@ -0,0 +1,69 @@
> [...]
> +# manpage argument in place in case someone wants to use this derivation to
> +# build a Git version of the tool that doesn't have the formatted man page
> +# included.
> +, generateManPage ? false
> +, ffmpegSupport ? true
> +, rtmpSupport ? true
> +, phantomjsSupport ? false
> +, hlsEncryptedSupport ? true

It's copied over from youtube-dl for people to enable it if they want to reduce size further.
