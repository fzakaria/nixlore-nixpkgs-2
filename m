From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildEnv: Prefer local builds
Date: Tue, 13 Jul 2021 11:16:32 +0000
Message-ID: <130076.c879000707@nixpkgs.nixlore.dev>
In-Reply-To: <130076@nixpkgs.nixlore.dev>
References: <130076@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130076#issuecomment-879000707
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This will fetch build tools even if a completely pre-built `buildEnv` is in the cache. You'll want to remove `allowSubstitutes = false`.
