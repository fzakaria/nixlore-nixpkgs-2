From: "lockejan" <lockejan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: clojure-lsp fails to build on darwin
Date: Tue, 29 Mar 2022 15:52:13 +0000
Message-ID: <166267.c1082052034@nixpkgs.nixlore.dev>
In-Reply-To: <166267@nixpkgs.nixlore.dev>
References: <166267@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/166267#issuecomment-1082052034
X-GitHub-Login: lockejan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > > > Ok, it seems that the fixes on #163924 was not sufficient to fix `graalvm-ce`.
> > > > Let me take a look.
> > > 
> > > 
> > > Forget it, the actual issue is that #163924 was merged in `staging`.
> > 
> > 
> > I tried installing clojure-lsp from my local nixpkgs-repo (including the mentioned PR) and it failed. I don't expect this PR to solve the issue. 🤔
> 
> Did you backport the `graalvm11-ce` changes though 🤔 ?

Sry, I don't follow? Which changes?
(Anyway, I understand that graalvm11-ce breaks the whole build and clojure-lsp seems to be fine.)
