From: "hrdinka" <hrdinka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] zncModules.clientbuffer: 2015-08-27 -> 2020-04-24
Date: Fri, 02 Oct 2020 12:19:45 +0000
Message-ID: <99289.c702702761@nixpkgs.nixlore.dev>
In-Reply-To: <99289@nixpkgs.nixlore.dev>
References: <99289@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/99289#issuecomment-702702761
X-GitHub-Login: hrdinka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, that was definitely the problem. Just add another commit to this pull request and make sure to name both correct regarding https://nixos.org/manual/nixpkgs/stable/#chap-submitting-changes

The actual commit containing the update should be name `zncModules.clientbuffer: 2015-08-27 -> 2020-04-24`
and the first commit `maintainers: add szlend`. This way we keep our commit history nice and tidy :) Gits interactive rebase `git rebase -i …` comes in handy for such jobs.
