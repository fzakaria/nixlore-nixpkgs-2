From: "siraben" <siraben@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.swspotify: init at 1.2.1, swaglyrics: init at 1.2.2
Date: Mon, 14 Sep 2020 09:18:32 +0000
Message-ID: <96051.c691931721@nixpkgs.nixlore.dev>
In-Reply-To: <96051@nixpkgs.nixlore.dev>
References: <96051@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96051#issuecomment-691931721
X-GitHub-Login: siraben
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think I realize what's happening now by testing with `nix-shell` after `unpackPhase`, there doesn't seem to be a `tests` folder, is this due to the tests not being uploaded to PyPI?
