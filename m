From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] pythonPackages.feedparser: 5.2.1 -> 6.0.1
Date: Thu, 19 Nov 2020 03:43:45 +0000
Message-ID: <101635.c730109786@nixpkgs.nixlore.dev>
In-Reply-To: <101635@nixpkgs.nixlore.dev>
References: <101635@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101635#issuecomment-730109786
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@delroth it's help mitigate users having broken packages at runtime.  Sure, it's burdensome, and probably should have been included when initially added. But it's better to break during the build, than break at runtime. 

Also, when doing mass package updates, it's either myself or @FRidh trying to stabilize the entire package set, E.g. #101636 . So, it's still important to have packages which demonstrate breakages during build.
