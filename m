From: "b12f" <b12f@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Openproject
Date: Sun, 30 Jun 2024 11:57:02 +0000
Message-ID: <191159.c2198537099@nixpkgs.nixlore.dev>
In-Reply-To: <191159@nixpkgs.nixlore.dev>
References: <191159@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/191159#issuecomment-2198537099
X-GitHub-Login: b12f
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes that's mine. That attempt is entirely unfinished.

I'm too inexperienced in ruby/gemfile packaging to handle the [internal linking](https://github.com/opf/openproject/blob/dev/Gemfile.modules#L19) that openproject does with its gems. OpenProject recently started using Turbo next to the Angular frontend, so building the frontend is probably also a bit more involved than it used to be. There's also a bunch of tooling in the setup that is only half-reproducible, like the [precompilation of assets](https://github.com/opf/openproject/blob/dev/docker/prod/setup/precompile-assets.sh#L11).

I'm a former employee of OP, and the team there is really nice around contributions. There are [scraps of a nix devshell left in the repo](https://github.com/opf/openproject/tree/dev/nix), and I know there's at least one current employee still using nix. If you're interested in packaging this, I'd be interested in helping out or tagging along.
