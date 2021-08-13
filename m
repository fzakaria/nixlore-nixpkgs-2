From: "smancill" <smancill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mkvtoolnix: 59.0.0 -> 60.0.0
Date: Fri, 13 Aug 2021 00:21:21 +0000
Message-ID: <133688.c898059474@nixpkgs.nixlore.dev>
In-Reply-To: <133688@nixpkgs.nixlore.dev>
References: <133688@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/133688#issuecomment-898059474
X-GitHub-Login: smancill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Force pushed to fix a small issue (`optional withGui` -> `optionals withGui`), I keep forgetting that when the argument is a list it should be `optionals`, it's confusing.
