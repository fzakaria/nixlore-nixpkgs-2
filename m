From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] julia: cleanup/reorganisation
Date: Thu, 22 Apr 2021 04:32:40 +0000
Message-ID: <117881.c824530507@nixpkgs.nixlore.dev>
In-Reply-To: <117881@nixpkgs.nixlore.dev>
References: <117881@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117881#issuecomment-824530507
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On Wed 21 Apr 2021, Samuel Ainsworth wrote:
>
> > > From my excessively jaded view, I would of course prefer to make added Julia 1.0 testing only mandatory on x86_64-linux…
> >
> > I am sympathetic to this, but I think v1.0.5 should work on macOS. @samuela: Since OfBorg got stuck yesterday and never got around to it, do you mind stepping in and “playing buildbot” for the julia_10 expression?
>
> Yeah I'm happy to pitch in some cpu cycles, just let me know what you'd like built. I haven't tested it but https://github.com/sickcodes/Docker-OSX may be worth a shot as well. It's may be faster than my underpowered macbook.

Virtual macOS images always freaks me out in terms of how legal they are, I was asking around in the Julia community last year for another project and I never really got a high level of clarity. In terms of commands, just check out the PR and then run `nix-build -A julia_10` in the repository root. Here is hoping that it works. >.< Ah, also, it is probably a good idea to turn on sandboxing or things that would crash and burn on Hydra will work perfectly fine on your box. Personally, I have it turned on on all my boxes at this point as it is easier than remembering it when I work on Nixpkgs.
