From: "ju1m" <ju1m@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] firefox: default to speech synthesis enabled
Date: Wed, 11 Oct 2023 10:44:31 +0000
Message-ID: <259534.c1757389160@nixpkgs.nixlore.dev>
In-Reply-To: <259534@nixpkgs.nixlore.dev>
References: <259534@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/259534#issuecomment-1757389160
X-GitHub-Login: ju1m
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, precisely, that's why I'm asking, knowing the closure size delta would have been helpful to make an informed trade-off. Maybe, like for `ffmpeg`, we should have more `wrapFirefox` derivations in `all-packages.nix` to let end-users make their own trade-offs.
