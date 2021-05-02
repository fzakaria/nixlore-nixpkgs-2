From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bottomify: init at 1.2.0
Date: Sun, 02 May 2021 20:15:09 +0000
Message-ID: <121446.c830865400@nixpkgs.nixlore.dev>
In-Reply-To: <121446@nixpkgs.nixlore.dev>
References: <121446@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121446#issuecomment-830865400
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> ofborg and my machine disagree on what hash should be used here, so something is weird. I'll give up and if someone more talented than I wishes to mess with it, feel free.

2 things could be happening. Files with unicode characters will create different sha when using HPFS (Apple) vs other file systems. Or, your sha is out of date, however, since there's already an FOD with that sha locally, nix isn't pulling in the latest FOD because there's "already one in the cache".
