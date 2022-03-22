From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/earlyoom: bring the module up to date
Date: Tue, 22 Mar 2022 06:27:15 +0000
Message-ID: <163663.c1074785602@nixpkgs.nixlore.dev>
In-Reply-To: <163663@nixpkgs.nixlore.dev>
References: <163663@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/163663#issuecomment-1074785602
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't like the string bit at all as we have no way of verifying that we're passing a sane value through.

Instead add 2 new integer options for the corresponding kill values and use those to generate the proper string.
