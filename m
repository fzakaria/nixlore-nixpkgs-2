From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python38: 3.8.14 -> 3.8.15; python37: 3.7.14 -> 3.7.15
Date: Sat, 15 Oct 2022 00:16:02 +0000
Message-ID: <196003.c1279607333@nixpkgs.nixlore.dev>
In-Reply-To: <196003@nixpkgs.nixlore.dev>
References: <196003@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/196003#issuecomment-1279607333
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

And python37.tests won't pass since there is an infinite recursion between setuptools_scm and importlib-metadata.
