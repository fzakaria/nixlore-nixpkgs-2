From: "alexarice" <alexarice@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] agdaPackages.standard-library: 1.3 -> 1.4
Date: Fri, 18 Sep 2020 09:18:58 +0000
Message-ID: <98199.r491293079@nixpkgs.nixlore.dev>
In-Reply-To: <98199@nixpkgs.nixlore.dev>
References: <98199@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98199#pullrequestreview-491293079
X-GitHub-Login: alexarice
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

I'd prefer not to modify the test here, and likely not in this way. I don't think anything else checks that all their packages build.

I think the three options here are:
+ Update standard library and mark everything broken
+ Don't update yet and wait for some things to catch up
+ Add a `standard-library_1.3` package
