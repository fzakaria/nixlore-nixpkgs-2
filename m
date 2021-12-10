From: "aaronpkelly" <aaronpkelly@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Spotify fails during start
Date: Fri, 10 Dec 2021 16:39:27 +0000
Message-ID: <137349.c991122335@nixpkgs.nixlore.dev>
In-Reply-To: <137349@nixpkgs.nixlore.dev>
References: <137349@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/137349#issuecomment-991122335
X-GitHub-Login: aaronpkelly
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I just saw this too, and I fixed it by removing spotify's cache directory: `rm -rf ~/.cache/spotify`. For me, it started happening after spotify crashed, so maybe something got corrupted.

this was my problem, thank you for your solution
