From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lib/generators: uninline recursion depth tracking
Date: Sat, 23 Apr 2022 11:06:34 +0000
Message-ID: <168327.c1107453417@nixpkgs.nixlore.dev>
In-Reply-To: <168327@nixpkgs.nixlore.dev>
References: <168327@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/168327#issuecomment-1107453417
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I think @infinisil added that originally?

@Profpatsch I added it originally it in #131205 and also filed a PR #168374 to fix it using `withRecursion`.

However, @K900 brought some valid concerns up regarding my solution, so I'd leave it up to you to decide :) 

(sorry for my late replies, was sick recently and had a lot of other stuff to take care of after that)
