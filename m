From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib: add toApp
Date: Sun, 16 Aug 2020 19:26:18 +0000
Message-ID: <95615.c674567195@nixpkgs.nixlore.dev>
In-Reply-To: <95615@nixpkgs.nixlore.dev>
References: <95615@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95615#issuecomment-674567195
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sorry of this is inappropriate, but how about moving this into stdenv.mkDerivation and have the path verified (that it exists) at build time? Usage could be e.g. pkgs.bash.app.
