From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] pkgs.dockertools.buildLayeredImage: customisable layering strategy
Date: Fri, 11 Mar 2022 15:11:14 +0000
Message-ID: <122608.c1065202597@nixpkgs.nixlore.dev>
In-Reply-To: <122608@nixpkgs.nixlore.dev>
References: <122608@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122608#issuecomment-1065202597
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think what this needs is
1. rebase
2. a test case reproducing rihardsk's problem, assuming it also affects the default pipeline
3. some expectation management regarding the dsl. It's in development and is very likely to change. Worst case, users can delete their pipelines, so that's not terrible, but it is when they don't expect to have to.
4. merge
