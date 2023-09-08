From: "angerman" <angerman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Add ucrt64 mingw toolchain.
Date: Fri, 08 Sep 2023 03:19:13 +0000
Message-ID: <253939.c1711019735@nixpkgs.nixlore.dev>
In-Reply-To: <253939@nixpkgs.nixlore.dev>
References: <253939@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/253939#issuecomment-1711019735
X-GitHub-Login: angerman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@shlevy did open #171418 a while ago, but eventually got reverted in #173487; This PR explicitly tries to _only_ do the UCRT part with GCC for now.
