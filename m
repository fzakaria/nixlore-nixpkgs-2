From: "andreisergiu98" <andreisergiu98@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] radarr: 0.2.0.1504 -> 3.0.2.4552
Date: Mon, 15 Mar 2021 09:49:50 +0000
Message-ID: <115938.c799279810@nixpkgs.nixlore.dev>
In-Reply-To: <115938@nixpkgs.nixlore.dev>
References: <115938@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115938#issuecomment-799279810
X-GitHub-Login: andreisergiu98
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Your concerns did bother me too. I will make some tests to see if the mono build is still working, if it is should I create a different PR?

I was thinking of other ways to circumvent this and I think we could:
- build from source - I don't really know how to do it yet :))), and I don't know if there are other downsides to this besides making the definition more complex, which is reason enough not to do it.
- standard multi release definitions - I was thinking maybe we could create a standard way to fetch multiple releases, one that could be picked up by the bot.
