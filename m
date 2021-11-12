From: "cole-h" <cole-h@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Spotify fails during start
Date: Fri, 12 Nov 2021 16:46:35 +0000
Message-ID: <137349.c967259997@nixpkgs.nixlore.dev>
In-Reply-To: <137349@nixpkgs.nixlore.dev>
References: <137349@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/137349#issuecomment-967259997
X-GitHub-Login: cole-h
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just saw this too, and I fixed it by removing spotify's cache directory: `rm -rf ~/.cache/spotify`. For me, it started happening after spotify crashed, so maybe something got corrupted.
