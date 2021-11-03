From: "lovesegfault" <lovesegfault@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] nix: 2.3.16 -> 2.4
Date: Wed, 03 Nov 2021 22:46:40 +0000
Message-ID: <144197.c960253035@nixpkgs.nixlore.dev>
In-Reply-To: <144197@nixpkgs.nixlore.dev>
References: <144197@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144197#issuecomment-960253035
X-GitHub-Login: lovesegfault
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah, we have a number of tests in `lib/tests/release.nix` which rely on the output of Nix, AIUI.

Since with 2.4 the output has vastly changed, they are now all broken.
