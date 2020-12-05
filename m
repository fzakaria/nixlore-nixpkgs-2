From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pass: add find and grep as dependencies
Date: Sat, 05 Dec 2020 11:19:12 +0000
Message-ID: <105869.c739237466@nixpkgs.nixlore.dev>
In-Reply-To: <105869@nixpkgs.nixlore.dev>
References: <105869@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105869#issuecomment-739237466
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm sorry, but I really consider this blindly posting build logs without *any* context or investigation (and only a *single* log message, full logs can be displayed with `nix build -L` btw) an actual anti-pattern. Like everyone else contributing here, I do my best to avoid breaking other people's workflow with my changes and if I see such a (IMHO misleading) post, I'll have to check on a platform where I don't own builders for myself, whether I introduced a regression or not.

And to be frank, I'm actually afraid that if we do this more extensively, people will stop taking those posts sufficiently serious and therefore stop caring about fixing potential regressions.

Please don't get me wrong though, of course I don't mean this personally and I appreciate everyone who invests free time in `nixpkgs`, I just want to make clear that I don't think it's a reasonable approach to report build failures and regressions.
