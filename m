From: "Xyz00777" <Xyz00777@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/howdy: init
Date: Wed, 04 Jun 2025 20:44:22 +0000
Message-ID: <216245.c2941405608@nixpkgs.nixlore.dev>
In-Reply-To: <216245@nixpkgs.nixlore.dev>
References: <216245@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216245#issuecomment-2941405608
X-GitHub-Login: Xyz00777
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

so @CutestNekoAqua and i tried to use it on my system. beside of the problem with that the camera path is changing frequently, we were able to install it.
when we use 'sudo howdy test' it works without problems, if we use 'sudo -E howdy test' than it looks like every second frame is black. When we use 'sudo howdy add' it looks like it detects my face an than starts something in the background with takes up all my laptop cpus to 100% for quite some time (didnt found out if it finishes at some point :D
based on that we werent able to test the pam settings until now
edit: 1 hour later, the cpu is still at 100%
i also wanted to ask, why is the beta version getting used and not the stable 2.6.1? i know its around 5 years old but did you tested if it works with less problems?
