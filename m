From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stdenv/cross: remove now-redundant `file` nativeBuildInput on mingw
Date: Sun, 02 Oct 2022 00:15:51 +0000
Message-ID: <176597.c1264513762@nixpkgs.nixlore.dev>
In-Reply-To: <176597@nixpkgs.nixlore.dev>
References: <176597@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/176597#issuecomment-1264513762
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Not sure how to proceed.

I think the line removed by this commit was unnecessary even before `file` became part of `stdenv`.
