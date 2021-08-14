From: "lucasew" <lucasew@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib/formats: fix #133802
Date: Sat, 14 Aug 2021 14:04:27 +0000
Message-ID: <133807.c898898688@nixpkgs.nixlore.dev>
In-Reply-To: <133807@nixpkgs.nixlore.dev>
References: <133807@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/133807#issuecomment-898898688
X-GitHub-Login: lucasew
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@mohe2015 for real IDK, I've seen some examples that use literal or custom YAML generations not relying on this function.

Maybe it can even generate but what kind of derivation rely on YAML generators? Configuration generators like home-manager, this can lead to a lot of derivations being rebuild but it should be only simple stuff on top of the tree.
