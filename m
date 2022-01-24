From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] SDL2: 2.0.14 -> 2.0.20
Date: Mon, 24 Jan 2022 23:42:08 +0000
Message-ID: <136166.c1020662262@nixpkgs.nixlore.dev>
In-Reply-To: <136166@nixpkgs.nixlore.dev>
References: <136166@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136166#issuecomment-1020662262
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @ofborg build SDL2 @ofborg test SDL2
> 
> @jonringer how do we handle updates like this one?

I would probably see if some of the more visible downstream dependencies still work. 

In context of https://github.com/NixOS/rfcs/pull/119, we would just have the "most likely to break packages" listed under `passthru.tests`.
