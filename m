From: "r-burns" <r-burns@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [staging] coreutils: 8.32 -> 9.0
Date: Sun, 26 Sep 2021 18:20:39 +0000
Message-ID: <139541.c927348545@nixpkgs.nixlore.dev>
In-Reply-To: <139541@nixpkgs.nixlore.dev>
References: <139541@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/139541#issuecomment-927348545
X-GitHub-Login: r-burns
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Cherry-picked 97c7af3f4dab4fb715b65786e3be5ac1b507618e (this PR) back to 7c86d10590ccc5330fed0866fe937faf3e36f7a3 (master).

Encountered during x86_64-darwin stdenv bootstrap: `make[2]: *** No rule to make target '-lintl', needed by 'src/coreutils'.  Stop.`
