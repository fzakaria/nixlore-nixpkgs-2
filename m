From: "Mindavi" <Mindavi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] waf: fix cross-compiling by not overriding python in all-packages.nix
Date: Sat, 16 Oct 2021 15:35:03 +0000
Message-ID: <141821.c944935213@nixpkgs.nixlore.dev>
In-Reply-To: <141821@nixpkgs.nixlore.dev>
References: <141821@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141821#issuecomment-944935213
X-GitHub-Login: Mindavi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff LGTM. Consider cross-building one of the packages that depend on this as well (they will of course run the compiler on the build platform, but it's a good sanity check), e.g. by applying this patch: https://github.com/NixOS/nixpkgs/pull/140292
