From: "SuperSamus" <SuperSamus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haruna: 0.7.3 -> 0.8.0
Date: Wed, 04 May 2022 09:50:05 +0000
Message-ID: <171328.c1117124783@nixpkgs.nixlore.dev>
In-Reply-To: <171328@nixpkgs.nixlore.dev>
References: <171328@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/171328#issuecomment-1117124783
X-GitHub-Login: SuperSamus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This fixes #169970, but it should do more stuff like changing homepage, moving some dependencies to nativeBuildInputs or (optionally) changing from youtube-dl to yt-dlp.
I was going to do a PR before I saw yours, here's my commit (I may have done something wrong there): https://github.com/SuperSamus/nixpkgs/commit/719c2e2a88173a240b5afb49a789f6253eea092f
Problem is, Haruna doesn't open with that (see the issue), and I don't know why, maybe it's something on my end?
By the way, does upgrading Haruna do anything about #170026?
