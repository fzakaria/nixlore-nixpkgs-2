From: "alexvorobiev" <alexvorobiev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3.pkgs.phik: fix build
Date: Wed, 18 May 2022 15:39:13 +0000
Message-ID: <172751.c1130180803@nixpkgs.nixlore.dev>
In-Reply-To: <172751@nixpkgs.nixlore.dev>
References: <172751@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172751#issuecomment-1130180803
X-GitHub-Login: alexvorobiev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@KAction After adding scikit-build I also added `format = "pyproject";` and that fixed the build for me. I didn't have to disable the tests. I don't use the package directly, I only need it as a dependency of pandas-profiling which now builds for me but I haven't tested it thoroughly yet.
