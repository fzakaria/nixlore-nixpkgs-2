From: "Mindavi" <Mindavi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hugo: broken = stdenv.isDarwin -> stdenv.isDarwin && stdenv.isx86_64
Date: Thu, 02 Jun 2022 05:20:47 +0000
Message-ID: <175653.c1144447937@nixpkgs.nixlore.dev>
In-Reply-To: <175653@nixpkgs.nixlore.dev>
References: <175653@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/175653#issuecomment-1144447937
X-GitHub-Login: Mindavi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I was a bit too eager with just doing isDarwin, probably should've added isx86_64 after all.

I assumed (incorrectly) that it couldn't be that so much of them were due to the old SDK.
