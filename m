From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages.shellFor: fix value of NIX_GHC_DOCDIR
Date: Sat, 18 Dec 2021 06:02:52 +0000
Message-ID: <150968.c997151475@nixpkgs.nixlore.dev>
In-Reply-To: <150968@nixpkgs.nixlore.dev>
References: <150968@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/150968#issuecomment-997151475
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I’ll try to have a look the day after tomorrow. I would like to compare build times before and also check again how ghc-paths handles this value (and how it’s used by its reverse dependencies). E. g. if you can get doc paths of individual packages using ghc-pkg I’d prefer to hide this feature behind a flag, but we’ll see.

> On 17. Dec 2021, at 19:49, Dmitry Bogatov ***@***.***> wrote:
> 
> ﻿
> Rebased.
> 
> —
> Reply to this email directly, view it on GitHub, or unsubscribe.
> Triage notifications on the go with GitHub Mobile for iOS or Android. 
> You are receiving this because your review was requested.
