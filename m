From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dockerTools: replace --no-clobber with --update=none
Date: Sat, 19 Aug 2023 13:13:58 +0000
Message-ID: <248735.c1684941203@nixpkgs.nixlore.dev>
In-Reply-To: <248735@nixpkgs.nixlore.dev>
References: <248735@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/248735#issuecomment-1684941203
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Since I can't run the integration tests unless both the `fakechroot` issue and the `--no-clobber` issue are resolved, should these two changes be done in a single PR?

Sounds good to me. By running the tests we can't accidentally merge something wrong and that keeps the process and history clean.
