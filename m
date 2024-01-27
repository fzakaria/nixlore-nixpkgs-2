From: "evils" <evils@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] opencascade-occt: 7.6.2 -> 7.8.1
Date: Sat, 27 Jan 2024 04:21:44 +0000
Message-ID: <149796.c1912976541@nixpkgs.nixlore.dev>
In-Reply-To: <149796@nixpkgs.nixlore.dev>
References: <149796@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/149796#issuecomment-1912976541
X-GitHub-Login: evils
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

my current recommendation is to override prusa-slicer to accept the latest OCCT and checking if OCCT updates break it
mostly because prusa-slicer seems to be the only package that has a strict dependency on an OCCT version
and i don't have the impression OCCT is prone to breaking things
(mind you, i say this without having tested anything with OCCT 7.8)
