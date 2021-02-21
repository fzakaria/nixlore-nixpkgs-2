From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cargo-limit: 0.0.5 -> 0.0.6, shellhub-agent: 0.5.1 -> 0.5.2
Date: Sun, 21 Feb 2021 01:39:57 +0000
Message-ID: <113847.c782778638@nixpkgs.nixlore.dev>
In-Reply-To: <113847@nixpkgs.nixlore.dev>
References: <113847@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113847#issuecomment-782778638
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > I looked at the proposed suggestion to avoid using buildFlagsArray however, I did not find an alternative. Looking at similar packages, which also use Go ldflags build options, they do the same.
> 
> Yes, my understanding is also that there's not a good fix for this for golang yet, other than perhaps using `buildFlags` rather than `buildFlagsArray`. Sorry for the non-actionable noise with the bot.

The test should be adapted to follow the exact examples here https://github.com/NixOS/nixpkgs/blob/master/doc/languages-frameworks/go.section.md#buildflagsarray-and-buildflags-ex-gobuildflags-noarray
