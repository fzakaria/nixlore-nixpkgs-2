From: "stigtsp" <stigtsp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] perlPackages.AppMusicChordPro: init at 0.977
Date: Wed, 14 Oct 2020 09:26:59 +0000
Message-ID: <100295.r508155992@nixpkgs.nixlore.dev>
In-Reply-To: <100295@nixpkgs.nixlore.dev>
References: <100295@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/100295#pullrequestreview-508155992
X-GitHub-Login: stigtsp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Found two more things:
- url for `AppMusicChordPro` should be quoted
- Breaks on Darwin due to: Wx not supporting the platform, and `bin/chordpro` needs `shortenPerlShebang`
