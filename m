From: "delroth" <delroth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `SDL_mixer` runtime closure pulls in `-dev` packages into games closures
Date: Wed, 21 Sep 2022 01:31:25 +0000
Message-ID: <191770.c1253096764@nixpkgs.nixlore.dev>
In-Reply-To: <191770@nixpkgs.nixlore.dev>
References: <191770@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/191770#issuecomment-1253096764
X-GitHub-Login: delroth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've spent the last hour doing roughly the same thing to remove -dev packages from the `steam` closure... before finding this bug and its linked PRs of course :-)

I put some reviews on the linked PRs, I had independently came up with roughly the same changes locally. Thanks!
