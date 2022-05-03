From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mindustry: propagate more runtime depends
Date: Tue, 03 May 2022 18:20:50 +0000
Message-ID: <171027.c1116415779@nixpkgs.nixlore.dev>
In-Reply-To: <171027@nixpkgs.nixlore.dev>
References: <171027@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/171027#issuecomment-1116415779
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think the best test would be to tweak upstream package to perform all of it's initialization on something like `$out/bin/mindustry --version` so it would be readily usable in `passthru.tests`. But I suspect it will require writing a bit of java code.
