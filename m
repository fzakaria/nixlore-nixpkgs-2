From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] setuptoolsDepsVersionHook: init
Date: Wed, 27 Apr 2022 20:31:52 +0000
Message-ID: <170346.c1111452840@nixpkgs.nixlore.dev>
In-Reply-To: <170346@nixpkgs.nixlore.dev>
References: <170346@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170346#issuecomment-1111452840
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> superherointj writes:
> I find `unlock` a more general and precise term for unlocking the dependencies lock.
> 
> I can instantly understand what `unlockPythonDeps` mean. While `relaxPythonDeps` is more nuanced, wasn't sure if relax meant to constrain to major version of dependency or something really like unlock. It's subtle, I guess.
> 
> @thiagokokada said on Telegram that he prefers `relax` over `unlock`.

Relax is the term used by all over nixpkgs (grep the code or check the commit logs) and also it makes more sense in this case because this is not a lock file necessary. We are just relaxing some dependencies constraints.
