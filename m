From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] WIP SurrealDB package and service #187973 [Help Wanted]
Date: Sat, 19 Nov 2022 23:44:05 +0000
Message-ID: <187990.c1320993447@nixpkgs.nixlore.dev>
In-Reply-To: <187990@nixpkgs.nixlore.dev>
References: <187990@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/187990#issuecomment-1320993447
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've got a proof of concept module at https://github.com/NixOS/nixpkgs/pull/201976
I'll probably merge soon. I'd be curious to have some feedback when you have a moment.
I've tested it, unfortunately surrealdb doesn't have a way to pass secrets through files, so there is no secure way yet to pass credentials. I've filled an issue upstream, hoping it will get picked up soon. If nothing happens by the end of the year, we can re-think how to pass credentials.
