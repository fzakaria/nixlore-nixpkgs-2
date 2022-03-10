From: "baloo" <baloo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] swtpm: fix build on darwin
Date: Thu, 10 Mar 2022 19:35:07 +0000
Message-ID: <163569.c1064421108@nixpkgs.nixlore.dev>
In-Reply-To: <163569@nixpkgs.nixlore.dev>
References: <163569@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/163569#issuecomment-1064421108
X-GitHub-Login: baloo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Luflosi 

@willcohen needed python because it's only provided if you run tests (which he disabled on macos). Since you're running tests, python is provided.

I still believe it makes sense to bring python in `nativeBuildInputs` as it fixes cross compilation too (this is checked by autoconf, as will showed).
