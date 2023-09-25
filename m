From: "bendlas" <bendlas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixos/{sudo,-rs}: revert sudo-rs, make own module
Date: Mon, 25 Sep 2023 23:05:47 +0000
Message-ID: <256491.c1734581801@nixpkgs.nixlore.dev>
In-Reply-To: <256491@nixpkgs.nixlore.dev>
References: <256491@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/256491#issuecomment-1734581801
X-GitHub-Login: bendlas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @mkg20001 It is really unfortunate that you merged this again when I explicitly wrote that we need to wait approval from @nbraud as they are mentioned as maintainers, and I am not sure they agreed on this.

I agree. The more I'm looking at this, the more I regret not just straight having pushed the button on @RaitoBezarius' revert and having this PR rebased, and instead giving @mkg20001 the option to cave to the pressure in a way that again disrespects both a reviewer's as well as a contributor's time and commitment :disappointed:

Looking back at the original PRs, I also regret directing a lot of my talking-to at you, @nbraud, when you clearly made efforts at letting yourself be directed, and relying on face-value communication. As just a contributor you're not expected to be aware of all the nuances of coordination within the NixOS org (like the module being maintained by the pkg maintainers). If a NixOS member, in this case @mkg20001, helps you with your PR outside of their area of responsibility, it falls upon them to ensure the necessary consensus is built before pushing anything. So, @nbraud, I'd like to offer my apology for (what I assume to be) your initial contribution experience with NixOS. And I hope you'll consider contributing again in the future.
