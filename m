From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lib/modules: Finally remove deprecated types.optionSet
Date: Fri, 18 Mar 2022 10:42:23 +0000
Message-ID: <164651.c1072287516@nixpkgs.nixlore.dev>
In-Reply-To: <164651@nixpkgs.nixlore.dev>
References: <164651@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/164651#issuecomment-1072287516
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`pkgs/test/mkOption` still tries to reference option sets, but it is horribly bitrotten; essentially untouched since '08.
It is safe to remove, but begs the question whether option merging is sufficiently tested in `lib/tests/modules.sh`? The test case description comments don't seem to reference such requirements.
