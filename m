From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pkgsStatic.stdenv.cc.cc: put static libs in $lib
Date: Tue, 22 Mar 2022 18:00:17 +0000
Message-ID: <163489.c1075453391@nixpkgs.nixlore.dev>
In-Reply-To: <163489@nixpkgs.nixlore.dev>
References: <163489@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/163489#issuecomment-1075453391
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Ericson2314 I've changed this to put static libraries in $lib when the target platform is static, as we discussed.  I was a bit skeptical this would just work, but I've built all of Spectrum (which is a very heavy `pkgsStatic` user) with it, and everything seems fine, plus it still fixes the protobuf issue.
