From: "Mindavi" <Mindavi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gcc12, gcc13: always mangle __FILE__ into invalid store path
Date: Fri, 15 Sep 2023 06:26:41 +0000
Message-ID: <255192.c1720744270@nixpkgs.nixlore.dev>
In-Reply-To: <255192@nixpkgs.nixlore.dev>
References: <255192@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/255192#issuecomment-1720744270
X-GitHub-Login: Mindavi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This seems like a pretty safe change to me and will reduce closure size in (presumably) all sorts of places. My bash-foo is not up to speed, so I'll leave that to others.
