From: "blaggacao" <blaggacao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixFlakes: enable flakes
Date: Thu, 20 May 2021 05:43:46 +0000
Message-ID: <120141.c844716315@nixpkgs.nixlore.dev>
In-Reply-To: <120141@nixpkgs.nixlore.dev>
References: <120141@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120141#issuecomment-844716315
X-GitHub-Login: blaggacao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Thinking about that, I can understand that it would be very undesirable if someone accidentally starts depending on flakes without knowing this.

I agree, a CLI warning that an experimental feature is being used would ensure that no user is lead into false assumptions.

I guess one can see in `nixExperimental` an overshoot, but I still sustain and share your initial reasoning about `nixFlakes`.

So does "revert `nixExperimemtal` and add a warning into the `nix` command" sound like a solution?
