From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] stdenv: remove assumption of exactly two cross stages
Date: Thu, 26 Oct 2023 03:52:58 +0000
Message-ID: <251299.c1780373664@nixpkgs.nixlore.dev>
In-Reply-To: <251299@nixpkgs.nixlore.dev>
References: <251299@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/251299#issuecomment-1780373664
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Doesn't this break "identity cross compilation"? I.e. forcing a round of cross bootstrapping even though `buildPlatform == hostPlatform`.

I don't quite understand what you mean here.

Could you give an example (like `pkgsCross.something.something.something` or `(import <nixpkgs>) { ... }`) of where you see this happening?

> I don't yet have time to do rework things as I have wanted to for years,

@Ericson2314 I would like to hear more about this!  If I haven't already.
