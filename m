From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/flake: set up NIX_PATH and system flake registry automatically
Date: Sun, 26 Nov 2023 19:48:38 +0000
Message-ID: <254405.c1826879886@nixpkgs.nixlore.dev>
In-Reply-To: <254405@nixpkgs.nixlore.dev>
References: <254405@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/254405#issuecomment-1826879886
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Qyriad I agree if you mean that we have too much state, all called `nixpkgs`. We seem to disagree about adding magic to make them more same-y in certain circumstances, because that magic *will* break down and doesn't truly simplify anything, because each of those concepts still exists.
