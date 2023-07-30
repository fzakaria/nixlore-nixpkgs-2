From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] hardening flags: enable `fortify3` by default
Date: Sun, 30 Jul 2023 11:36:51 +0000
Message-ID: <224822.c1657116422@nixpkgs.nixlore.dev>
In-Reply-To: <224822@nixpkgs.nixlore.dev>
References: <224822@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224822#issuecomment-1657116422
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm, the command-line usage example does point to a tension here, since my intuitive expectation there would be that it overrides. It's arcane enough that I'm not sure whether it overrides my concern about packages silently (or deliberately due to log noise) getting downgraded hardening, though. The Nix toolchains are already a little weird for non-Nix use.

I think ideally we would get upstream to stop overriding hardening flags or patch them out ourselves, but I realize that that's a lot of work.
