From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/22] nixos/manual: remove md-to-db.sh
Date: Wed, 08 Feb 2023 17:28:28 +0000
Message-ID: <215324.c1422986295@nixpkgs.nixlore.dev>
In-Reply-To: <215324@nixpkgs.nixlore.dev>
References: <215324@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/215324#issuecomment-1422986295
X-GitHub-Login: pennae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

... or maybe not tomorrow. unfortunately mypy is not sophisticated enough to analyze match statements properly. in all instances we've tried it has failed to properly destructure match arguments and caused incorrect typecheck failures. guess we'll have to discount match again after all :slightly_frowning_face:
