From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stdenv: throw from ghcjs.cc.outputs rather than ghcjs.cc
Date: Wed, 04 Jan 2023 14:28:28 +0000
Message-ID: <208993.c1370998944@nixpkgs.nixlore.dev>
In-Reply-To: <208993@nixpkgs.nixlore.dev>
References: <208993@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208993#issuecomment-1370998944
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This might still be a good idea, but note both of you that I made a `stdenv.hasCC` which can be used to guard accesses to e.g. `stdenv.cc.isClang`.
