From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] youtube-dl: fix youtube.com download throttling
Date: Wed, 10 Nov 2021 21:57:13 +0000
Message-ID: <145422.c965781250@nixpkgs.nixlore.dev>
In-Reply-To: <145422@nixpkgs.nixlore.dev>
References: <145422@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/145422#issuecomment-965781250
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @thiagokokada No, I believe yt-dlp already has been patched upstream.

I think it would be better to just switch to `yt-dlp` them and not bother trying to patch `youtube-dl`. There is even an alias for compatibility: https://github.com/NixOS/nixpkgs/blob/master/pkgs/tools/misc/yt-dlp/default.nix#L15
