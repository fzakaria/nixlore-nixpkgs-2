From: "leungbk" <leungbk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.debugpy: init at 1.0.0b12
Date: Thu, 02 Jul 2020 21:25:26 +0000
Message-ID: <91448.c653227337@nixpkgs.nixlore.dev>
In-Reply-To: <91448@nixpkgs.nixlore.dev>
References: <91448@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91448#issuecomment-653227337
X-GitHub-Login: leungbk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> do you mind posting the failure. if it's specific to the nix sandbox, it's fine to skip it. But test failures may also indicate that something is truely broken.

Hmm, I can't seem to reproduce the failure right now. I made a fresh Python build with `debugpy` just now in a clean environment with the latest `master` branch of `nixpkgs`, and all the tests passed. But last night when I was upgrading my packages (including this package, which OP had posted on NUR) with the latest `nixos-unstable` channel, I observed that one test case (`test_systemexit`) failing. I suppose we can ignore it for now, and if it comes up again, I'll report back.
