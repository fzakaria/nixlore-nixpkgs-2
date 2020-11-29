From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] clang, cc-wrapper: Move `--gcc-toolchain` logic into CC wrapper
Date: Sun, 29 Nov 2020 16:19:17 +0000
Message-ID: <94582.c735418528@nixpkgs.nixlore.dev>
In-Reply-To: <94582@nixpkgs.nixlore.dev>
References: <94582@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94582#issuecomment-735418528
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

OK I rebased this, and added a `isLinux` condition to hew close to what we had before at the cost of some extra complexity, a long with a comment explaining the situation and how we might fix it better.
