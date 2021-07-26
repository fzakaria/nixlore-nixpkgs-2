From: "mkg20001" <mkg20001@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] yt-dlp: init at 2021.07.21
Date: Mon, 26 Jul 2021 14:38:40 +0000
Message-ID: <131110.rc676666998@nixpkgs.nixlore.dev>
In-Reply-To: <131110.rc676663909@nixpkgs.nixlore.dev>
References: <131110@nixpkgs.nixlore.dev> <131110.rc676663909@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/131110#discussion_r676666998
X-GitHub-Login: mkg20001
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/yt-dlp/default.nix b/pkgs/tools/misc/yt-dlp/default.nix
> @@ -0,0 +1,69 @@
> [...]
> +, zip, ffmpeg, rtmpdump, phantomjs2, atomicparsley, pycryptodome, pandoc
> +, fetchFromGitHub
> +, websockets, mutagen
> +# Pandoc is required to build the package's man page. Release tarballs contain a
> +# formatted man page already, though, it will still be installed. We keep the
> +# manpage argument in place in case someone wants to use this derivation to
> +# build a Git version of the tool that doesn't have the formatted man page
> +# included.

Actually we're not fetching release tarballs since the package fetches directly from github, so I should remove that comment
