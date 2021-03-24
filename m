From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: use stdenvNoCC when not building
Date: Wed, 24 Mar 2021 12:40:31 +0000
Message-ID: <117451.c805787632@nixpkgs.nixlore.dev>
In-Reply-To: <117451@nixpkgs.nixlore.dev>
References: <117451@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117451#issuecomment-805787632
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'd expect breakage, if any, to be in the form of failed builds, which isn't the end of the world.
It looks like you went for drvs with `dontBuild = true`. That seems like it would correlate well with not using a C compiler.
A random sample should be enough to decide whether this is good enough.
