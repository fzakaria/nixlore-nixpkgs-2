From: "trepetti" <trepetti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] marker: init at 2020.04.04
Date: Wed, 02 Dec 2020 21:32:57 +0000
Message-ID: <100653.c737509078@nixpkgs.nixlore.dev>
In-Reply-To: <100653@nixpkgs.nixlore.dev>
References: <100653@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/100653#issuecomment-737509078
X-GitHub-Login: trepetti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[The most recent maintainers wiki entry says we should probably hold off on backporting the package.](https://gist.github.com/grahamc/c60578c6e6928043d29a427361634df6#what-to-backport)

Adding a new channel to nix-env install packages is super easy, though:

```
nix-channel --add https://nixos.org/channels/nixpkgs-unstable unstable
nix-env -iA unstable.marker
```

And that should do it. You don't even need to be root.
