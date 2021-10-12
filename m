From: "jbedo" <jbedo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rPackages.styler: fix build
Date: Tue, 12 Oct 2021 03:24:46 +0000
Message-ID: <141315.c940622178@nixpkgs.nixlore.dev>
In-Reply-To: <141315@nixpkgs.nixlore.dev>
References: <141315@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141315#issuecomment-940622178
X-GitHub-Login: jbedo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I actually have fixed it here https://github.com/jbedo/nixpkgs/commit/83ada1edeef94564acafab0cd4a5ea0569ceb1a4 but haven't merged it into r-updates yet. All packages that use R.cache have to be overridden. I've just created a PR to merge these in at https://github.com/NixOS/nixpkgs/pull/141317. OK with merging that instead since it fixes a bunch of other things too?
