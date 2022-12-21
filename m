From: "FaustXVI" <FaustXVI@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/github-runner: add workDir option
Date: Wed, 21 Dec 2022 11:07:32 +0000
Message-ID: <205526.c1361176541@nixpkgs.nixlore.dev>
In-Reply-To: <205526@nixpkgs.nixlore.dev>
References: <205526@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/205526#issuecomment-1361176541
X-GitHub-Login: FaustXVI
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi,

I was about to create that same PR :)

Great job @newAM !

I'd be happy to help merge this in any way I can (testing, review,…).

One little note while I was hacking the same thing, I found out that defining `--work` with the value `/tmp` is very interesting since `PrivateTmp` is used in `systemd`. That makes the directory attached to the lifecycle of the runner. Maybe it's a good default value ?

Regards
