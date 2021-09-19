From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libdnf: switch back to default stdenv.
Date: Sun, 19 Sep 2021 15:51:00 +0000
Message-ID: <138540.c922495106@nixpkgs.nixlore.dev>
In-Reply-To: <138540@nixpkgs.nixlore.dev>
References: <138540@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/138540#issuecomment-922495106
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This commit message is misleading — what this change does is switch back to the default stdenv, which on most platforms _is_ the gcc stdenv, not the clang one.  Could you rephrase it?
