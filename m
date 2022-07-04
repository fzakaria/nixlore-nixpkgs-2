From: "Profpatsch" <Profpatsch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib/types: Bracket the nested type descriptions for easier reading
Date: Mon, 04 Jul 2022 08:31:12 +0000
Message-ID: <180007.c1173518759@nixpkgs.nixlore.dev>
In-Reply-To: <180007@nixpkgs.nixlore.dev>
References: <180007@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/180007#issuecomment-1173518759
X-GitHub-Login: Profpatsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I think we can make a great improvement by adding one attribute to the types: descriptionIsAtomic, which is true for types that won't lead to ambiguities when put into a larger context, such as the "or" conjunction of either.

I would see that as a second step if somebody can find the time. The current situation is plain wrong, so fixing it is high priority to me.
