From: "seanybaggins" <seanybaggins@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] freetype: makeWrapper doesn't cross compile to windows
Date: Wed, 26 Jul 2023 22:51:47 +0000
Message-ID: <245615.c1652646974@nixpkgs.nixlore.dev>
In-Reply-To: <245615@nixpkgs.nixlore.dev>
References: <245615@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245615#issuecomment-1652646974
X-GitHub-Login: seanybaggins
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It looks like in this PR they solved the same problem by conditionally removing makeWrapper if the hostPlatfrom was windows.
https://github.com/NixOS/nixpkgs/pull/229465
