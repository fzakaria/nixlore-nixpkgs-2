From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] multimon-ng: drop qt4
Date: Tue, 06 Apr 2021 02:37:39 +0000
Message-ID: <118145.c813779698@nixpkgs.nixlore.dev>
In-Reply-To: <118145@nixpkgs.nixlore.dev>
References: <118145@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118145#issuecomment-813779698
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Mystery solved. We needed qt4 for qmake, but now it supports cmake, so add `libX11` and be done with it.
