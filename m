From: "TLATER" <TLATER@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: jdk14 fails to build
Date: Thu, 01 Apr 2021 11:39:04 +0000
Message-ID: <117897.c811848293@nixpkgs.nixlore.dev>
In-Reply-To: <117897@nixpkgs.nixlore.dev>
References: <117897@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/117897#issuecomment-811848293
X-GitHub-Login: TLATER
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@laniakea-landscape jdk15 from unstable works (maybe only because it's cached), jdk8 should work too. If your java application runs with either of those you can switch to those versions.

If you need jdk14 (unfortunately I do, lots of applications are stuck on exactly 14 because of the nashorn deprecation on 15 and build changes on 14), you can try one of the adoptopenjdk binaries from unstable (e.g. `adoptopenjdk-openj9-bin-14`). Sadly they don't have jfx, and presumably some other things this package had, so if you need any of that you're as stuck as I am until someone can fix this.
