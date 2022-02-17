From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Fetching paths from cache.nixos.org can get 'stuck'
Date: Thu, 17 Feb 2022 12:19:15 +0000
Message-ID: <160289.c1042891938@nixpkgs.nixlore.dev>
In-Reply-To: <160289@nixpkgs.nixlore.dev>
References: <160289@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/160289#issuecomment-1042891938
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Artturin 

> I can repro

How?

Here's a fix for a deadlock involving CurlDownloader and the interrupt handlers. May or may not be related. Does it repro with this fix applied?
 - https://github.com/NixOS/nix/pull/6052
