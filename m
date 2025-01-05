From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: tracking issue: by default packages aren't built with -fpie/ASLR support
Date: Sun, 05 Jan 2025 17:23:37 +0000
Message-ID: <205031.c2571695419@nixpkgs.nixlore.dev>
In-Reply-To: <205031@nixpkgs.nixlore.dev>
References: <205031@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/205031#issuecomment-2571695419
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think it would be feasible to just throw this into `staging` (not this cycle but the next one, I guess). As long as we can build a random sampling of packages (i.e. we feel confident that neither `stdenv` nor some other core packages are broken) we can fix any regressions during the `staging-next` cycle. Of course if you joined the Staging room on Matrix and actively helped out that would be ideal, but I’d like to see this get done as well.

Edit: (That’s assuming that the issues with the toolchain in the original report have been solved, of course.)
