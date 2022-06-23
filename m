From: "willcohen" <willcohen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] emscripten: 3.1.10 -> 3.1.14
Date: Thu, 23 Jun 2022 00:08:45 +0000
Message-ID: <178620.c1163784751@nixpkgs.nixlore.dev>
In-Reply-To: <178620@nixpkgs.nixlore.dev>
References: <178620@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/178620#issuecomment-1163784751
X-GitHub-Login: willcohen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The bump to 3.1.14 works when `main()` in the  `test.c` in `installPhase` is renamed to `__main_argc_argv()`. The latest force push returns this PR to 3.1.14 accordingly.
