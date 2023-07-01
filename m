From: "FlafyDev" <FlafyDev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] webcord: 4.2.0 -> 4.3.0, add updateScript
Date: Sat, 01 Jul 2023 23:03:13 +0000
Message-ID: <240974.c1616173227@nixpkgs.nixlore.dev>
In-Reply-To: <240974@nixpkgs.nixlore.dev>
References: <240974@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/240974#issuecomment-1616173227
X-GitHub-Login: FlafyDev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Hm yeah if this webcord package works with electron 25 on wayland, but not webcord-vencord, then overriding it might be the best option. Should I include that in this PR?

I'm not sure whether to include the override in this PR. But I guess it makes sense to include it, otherwise webcord-vencord breaks until another PR is made and merged, which I believe is less preferable.
