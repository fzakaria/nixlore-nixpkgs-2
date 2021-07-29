From: "starcraft66" <starcraft66@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: MultiMC package violates trademark requirements
Date: Thu, 29 Jul 2021 18:17:19 +0000
Message-ID: <131983.c889358803@nixpkgs.nixlore.dev>
In-Reply-To: <131983@nixpkgs.nixlore.dev>
References: <131983@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/131983#issuecomment-889358803
X-GitHub-Login: starcraft66
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Here we go, the ticking time bomb has finally gone off. MultiMC's developer is already notorious for blowing up at flathub maintainers regarding this issue.

Fortunately, having taken a quick look at the [ambee](https://github.com/NixOS/nixpkgs/issues/126677) debacle, it looks like we can stay in compliance of the author's branding request by simply setting `meta.hydraPlatforms = [];`, effectively preventing Hydra from building this package and having it redistributed in the binary cache. Unfortunately for MultiMC users, this will meant that Nix will have to build it on their machine.

I am possibly open to re-branding MultiMC, but not until work is done upstream to make branding changes very simple ones like it is the case for browsers like Firefox or Chromium. I have no interest in maintaining gigantic patch sets for branding changes.
