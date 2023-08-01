From: "thillux" <thillux@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libdivsufsort: fix cross-compilation
Date: Tue, 01 Aug 2023 17:30:50 +0000
Message-ID: <246588.c1660788031@nixpkgs.nixlore.dev>
In-Reply-To: <246588@nixpkgs.nixlore.dev>
References: <246588@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/246588#issuecomment-1660788031
X-GitHub-Login: thillux
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Interesting, when the project moved from google code to Github, they dropped the autotools support. https://github.com/y-256/libdivsufsort

Switching for autotools to cmake changed the library type from static to dynamic by default. The only dependency flips continues to work, as far as I can see.
