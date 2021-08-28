From: "mohe2015" <mohe2015@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/peertube: init service
Date: Sat, 28 Aug 2021 19:01:29 +0000
Message-ID: <119110.c907673953@nixpkgs.nixlore.dev>
In-Reply-To: <119110@nixpkgs.nixlore.dev>
References: <119110@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119110#issuecomment-907673953
X-GitHub-Login: mohe2015
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Maybe this is too soon but... Work seems to have stopped on this PR recently.  It works very well for me so I'd like to see it upstreamed.  What is the status of this PR? @Izorkin 

As as as I remember the problem is that the yarn packaging uses import-from-derivation, which is not allowed in nixpkgs. So we would need to investigate where this happens and then fix it.
