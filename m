From: "The-Compiler" <The-Compiler@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qt5.qtwebengine: Sessions restore patch
Date: Mon, 12 Oct 2020 20:48:54 +0000
Message-ID: <100041.c707338530@nixpkgs.nixlore.dev>
In-Reply-To: <100041@nixpkgs.nixlore.dev>
References: <100041@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/100041#issuecomment-707338530
X-GitHub-Login: The-Compiler
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Note this isn't a security patch - it patches crashes happening with Qt 5.15.1 which make it almost unusable otherwise, but they are not security related.

What I meant in https://github.com/NixOS/nixpkgs/pull/99456#issuecomment-703523943 is that it's a bad idea for the qutebrowser package to depend on Qt 5.14 instead of 5.15.
