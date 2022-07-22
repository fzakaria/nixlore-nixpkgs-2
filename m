From: "reedrw" <reedrw@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] slop: add missing libSM dependency
Date: Fri, 22 Jul 2022 21:26:16 +0000
Message-ID: <182506.c1192945814@nixpkgs.nixlore.dev>
In-Reply-To: <182506@nixpkgs.nixlore.dev>
References: <182506@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182506#issuecomment-1192945814
X-GitHub-Login: reedrw
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

slop was also recently broken by libSM dependency. Since maim depends on slop, I think it would make sense to also fix it for slop in this PR. In fact, I suspect fixing the dependency for slop will also fix it for maim.
