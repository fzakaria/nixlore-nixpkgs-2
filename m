From: "ttuegel" <ttuegel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] wrapProgram: preserve the original program filename
Date: Thu, 29 Sep 2022 15:59:58 +0000
Message-ID: <192086.c1262487267@nixpkgs.nixlore.dev>
In-Reply-To: <192086@nixpkgs.nixlore.dev>
References: <192086@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/192086#issuecomment-1262487267
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I agree that fixing `argv[0]` is a good goal, but why not make [`--inherit-argv0`](https://github.com/NixOS/nixpkgs/blob/26c27a7a0b6ab7e74a6235a9047d121cb3a18c88/pkgs/build-support/setup-hooks/make-wrapper.sh#L16) the default?
