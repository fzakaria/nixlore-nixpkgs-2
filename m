From: "nessdoor" <nessdoor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] anki: 2.1.15 -> 2.1.40 (fixes #112849) [DRAFT for others to pick up]
Date: Mon, 20 Sep 2021 17:29:00 +0000
Message-ID: <112921.c923131003@nixpkgs.nixlore.dev>
In-Reply-To: <112921@nixpkgs.nixlore.dev>
References: <112921@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112921#issuecomment-923131003
X-GitHub-Login: nessdoor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Final update: it works.

I'll test the thing a little more, clean up the build process, try to port it to the Nixpkgs framework and then open a PR that supersedes this one.

I hope these steps will be less painful.

I am very sorry for the wait.

EDIT:
Just in case I'll be hit by a bus tomorrow, you can find a quick ugly patch for the upstream build recipe under:
/ipfs/QmYhCM6myg2FsgFiK5hKsa8EahwRPQ2wdPXXMJHamDSn17
Warning: a lot of hardcoded Nix store paths that act as scotch tape.
