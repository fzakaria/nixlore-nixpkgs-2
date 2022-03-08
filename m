From: "ryanswrt" <ryanswrt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nim: `nimsuggest` can't open standard library
Date: Tue, 08 Mar 2022 07:14:23 +0000
Message-ID: <158456.c1061477519@nixpkgs.nixlore.dev>
In-Reply-To: <158456@nixpkgs.nixlore.dev>
References: <158456@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/158456#issuecomment-1061477519
X-GitHub-Login: ryanswrt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have a quick and dirty fix here - https://github.com/TheAncientGoat/nixpkgs/commit/6a627f415d6361be0d292f9e3691687c129bf639 ; probably better to fix the root cause as to why nimsuggest expects the stdlibrary to be at that particular path though
