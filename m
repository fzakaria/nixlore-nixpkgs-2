From: "zowoq" <zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] build-support/rust: add cargoPurityFlag parameter
Date: Sat, 10 Dec 2022 12:44:11 +0000
Message-ID: <187838.c1345257248@nixpkgs.nixlore.dev>
In-Reply-To: <187838@nixpkgs.nixlore.dev>
References: <187838@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/187838#issuecomment-1345257248
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>I will prepare a concrete proposal that will limit the use of --offline to builds that use [patch] stanzas.

At this stage I don't see that this would change my mind, frankly I think merging it will make nixpkgs worse off overall.

With more complicated cases like treewide patching it _may_  be more compelling but even after you update it with your proposal this PR is only a first step towards that.

I really don't think this should be merged until we can review the entire thing.

I realize you may not want to put in all of that work in without some assurance that it will be merged but I don't see that I can offer that.
