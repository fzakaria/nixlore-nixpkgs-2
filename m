From: "06kellyjac" <06kellyjac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: scipy doesn't build on Darwin
Date: Wed, 11 May 2022 12:34:34 +0000
Message-ID: <170143.c1123701727@nixpkgs.nixlore.dev>
In-Reply-To: <170143@nixpkgs.nixlore.dev>
References: <170143@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/170143#issuecomment-1123701727
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

can we just disable the tests on `x86_64-darwin` for now?

as a note `ulimit -n 1024` (or whatever) can bump the open file limit but you might then run into memory limits like I've experienced in #172548
