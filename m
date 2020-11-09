From: "Ekleog" <Ekleog@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] arcanist: copy directly from $PWD to pick up any applied patches
Date: Mon, 09 Nov 2020 19:43:34 +0000
Message-ID: <95879.c724236323@nixpkgs.nixlore.dev>
In-Reply-To: <95879@nixpkgs.nixlore.dev>
References: <95879@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95879#issuecomment-724236323
X-GitHub-Login: Ekleog
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks great to me! Actually, `diff -r` before/after this PR also shows it adds an executable (xhpast) though I'm not sure what exactly it is used for, and it now *removes* .hpp/.cpp yacc/lex files that were being leftover garbage, so it's a net plus even for people who don't use patches.

Thank you! :D
