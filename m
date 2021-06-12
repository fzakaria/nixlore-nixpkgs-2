From: "jasoncarr0" <jasoncarr0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: unbound config emitted with wrong order of keys
Date: Sat, 12 Jun 2021 05:32:47 +0000
Message-ID: <124780.c860002586@nixpkgs.nixlore.dev>
In-Reply-To: <124780@nixpkgs.nixlore.dev>
References: <124780@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/124780#issuecomment-860002586
X-GitHub-Login: jasoncarr0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I ran into this issue for domain-insecure, local-zone, and local-data when they appeared before server. Interestingly, I don't have this issue with forward-zone.

In my previous working config these were after `server` and worked in that position but don't work here where they're placed before `server`. I've confirmed that the lines themselves are character-for-character identical.

It seems like server should also be hardcoded to come first
