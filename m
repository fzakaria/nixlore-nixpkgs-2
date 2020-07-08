From: "timokau" <timokau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] exoscale-cli: 1.12.0 -> 1.14.0
Date: Wed, 08 Jul 2020 12:33:00 +0000
Message-ID: <92705.c655490522@nixpkgs.nixlore.dev>
In-Reply-To: <92705@nixpkgs.nixlore.dev>
References: <92705@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/92705#issuecomment-655490522
X-GitHub-Login: timokau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The `needs_work` status doesn't exist anymore since https://github.com/timokau/marvin-mk2/issues/29. The closest equivalent is `awaiting_changes`. Most of the time you should just let Marvin do its thing though, you don't have to set the state explicitly. It sets to `awaiting_changes` when you leave a change-requesting review. Its has recently become a bit more conservative with switching to that state (https://github.com/timokau/marvin-mk2/pull/58), since it doesn't hurt much to have a PR in `awaiting_reviewer` by mistake but it may hurt a lot to have it in `awaiting_changes` by mistake.

Marvin should of course have linked the usage document on opt-in, it failed to do so (https://github.com/timokau/marvin-mk2/pull/62).
