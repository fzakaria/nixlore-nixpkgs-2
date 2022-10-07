From: "tjni" <tjni@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] peertube: enable building on Darwin and aarch64-linux
Date: Fri, 07 Oct 2022 15:45:18 +0000
Message-ID: <194544.c1271760387@nixpkgs.nixlore.dev>
In-Reply-To: <194544@nixpkgs.nixlore.dev>
References: <194544@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194544#issuecomment-1271760387
X-GitHub-Login: tjni
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thank you for your review!

I updated `platforms` to `[ "x86_64-linux" "x86_64-darwin" "aarch64-darwin" ]` since `platforms.darwin` expands to also include `i686-darwin` and `armv7a-darwin`, which this PR doesn't handle.

I'm not sure it makes sense to update the platforms list for the NixOS tests, since they don't (can't (?)) run on Darwin.
