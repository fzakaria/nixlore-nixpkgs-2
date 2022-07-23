From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] platforms: use native arch parameters for apple-m1
Date: Sat, 23 Jul 2022 15:54:25 +0000
Message-ID: <166535.c1193146259@nixpkgs.nixlore.dev>
In-Reply-To: <166535@nixpkgs.nixlore.dev>
References: <166535@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/166535#issuecomment-1193146259
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah, this doesn't even build anything. Clang doesn't know about `+fp-armv8+neon+zcm+zcz+fullfp16` and yet it is able to use these as target-flags when called differently? I don't understand it.

I'm not sure this is worthwhile pursuing but I'll try to build a few benchmarks with the improved but reduced set.

I'm also not quite sure whether it makes sense to set arch and cpu differently. Shouldn't these flags go in CPU only?
