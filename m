From: "nessdoor" <nessdoor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/29] sourcehut: update all component; lots of fixes
Date: Mon, 07 Aug 2023 12:55:19 +0000
Message-ID: <245394.c1667806921@nixpkgs.nixlore.dev>
In-Reply-To: <245394@nixpkgs.nixlore.dev>
References: <245394@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245394#issuecomment-1667806921
X-GitHub-Login: nessdoor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I have set it explicitly, since I don't use/need all services.

Apparently, setting it explicitly was the old way of doing it, now replaced by the `<service>.enable` flag. I guess people never noticed the problem because everyone has legacy configs.

Another pain point is the need for all those OAuth IDs and secrets to be set manually, but I guess it would be non-trivial to come up with a safe way of generating them. Maybe this will have to be addressed in a future PR, but at least the documentation should be explicit about that.
