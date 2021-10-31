From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [invalid] Update default gcc from 10 to 11
Date: Sun, 31 Oct 2021 13:12:34 +0000
Message-ID: <143950.c955698434@nixpkgs.nixlore.dev>
In-Reply-To: <143950@nixpkgs.nixlore.dev>
References: <143950@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/143950#issuecomment-955698434
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think that package maintainers have less role in this kind of changes than usually, as the problems and solutions repeat quite a bit across packages.  (Another problem is that often there's noone listed or those who are really aren't active.)

Hydra would be there just to find the regressions.  Making a WIP PR for the update + branch in the official repo (or other ways of being OK to push there)... might lure some other contributors to the effort, but practical experience seems that usually we don't get more people participating on such projects.
