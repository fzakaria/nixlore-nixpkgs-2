From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] neochat / spectral cleanups
Date: Sun, 27 Dec 2020 14:21:28 +0000
Message-ID: <107700.c751473314@nixpkgs.nixlore.dev>
In-Reply-To: <107700@nixpkgs.nixlore.dev>
References: <107700@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107700#issuecomment-751473314
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I noticed you dropped kitemmodels

Not needed.

> along with the qt wrap hook)? 

When we use `mkDerivation` from `libsForQt5` this is handled for us.
