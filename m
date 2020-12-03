From: "phile314" <phile314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mucommander: Use jdk11 & gradle6
Date: Thu, 03 Dec 2020 18:25:24 +0000
Message-ID: <105784.c738196276@nixpkgs.nixlore.dev>
In-Reply-To: <105784@nixpkgs.nixlore.dev>
References: <105784@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105784#issuecomment-738196276
X-GitHub-Login: phile314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

:-(

I cannot reproduce this under linux so far. I guess the sandbox on Mac is different than the one on linux. I have checked all gradle calls and they all pass `--no-daemon`, so I am not sure why it tries to bind to a network interface. And the gradle source code is rather large, so I have no idea what's going on there.

I am not sure how to proceed here, as I do not have a Mac machine at hand to debug this.
