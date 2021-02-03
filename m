From: "jansol" <jansol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] pipewire: 0.3.18 -> 0.3.21
Date: Wed, 03 Feb 2021 00:19:26 +0000
Message-ID: <110615.c772107600@nixpkgs.nixlore.dev>
In-Reply-To: <110615@nixpkgs.nixlore.dev>
References: <110615@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110615#issuecomment-772107600
X-GitHub-Login: jansol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Speaking of AAC, should fdk_aac be added to buildInputs?

Done.

As for the config stuff, the current solution is ugly and terrible in many ways but should allow for easy(ish) prototyping something better. However figuring out the fine details of nix isn't really in my interests and I'd like to get back to following upstream releases ASAP so unless there are major complaints about the current state of this PR I'd like to merge it as is and let someone more knowledgeable figure out a nice way to configure pipewire and its session managers.
