From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages: cleaning up obsolete overrides (2/x)
Date: Fri, 26 Jun 2020 04:04:16 +0000
Message-ID: <91508.c649947533@nixpkgs.nixlore.dev>
In-Reply-To: <91508@nixpkgs.nixlore.dev>
References: <91508@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91508#issuecomment-649947533
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@svmhdvn When you send these PRs, can you make sure to run the following types of ofborg commands?  This makes it easy for someone to just quickly check if the packages are all still building:

@GrahamcOfBorg build haskellPackages.classy-prelude-yesod
@GrahamcOfBorg build haskellPackages.rank2classes
@GrahamcOfBorg build haskellPackages.HaTeX

(The aarch64 and darwin builders are sometimes not too reliable, so I'm basically looking at the x86_64 Linux ones)
