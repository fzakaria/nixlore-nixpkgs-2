From: "tjni" <tjni@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: po4a on Darwin
Date: Sat, 10 Jun 2023 20:44:10 +0000
Message-ID: <236560.c1585812608@nixpkgs.nixlore.dev>
In-Reply-To: <236560@nixpkgs.nixlore.dev>
References: <236560@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/236560#issuecomment-1585812608
X-GitHub-Login: tjni
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You're completely right, it looks like `msginit` changed behavior on OSX somehow. I'm going to pursue bisecting `gettext`, and I've asked on its mailing list for some pointers on how to build from its source in git instead of from released tarballs.
