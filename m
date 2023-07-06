From: "coderofsalvation" <coderofsalvation@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] milkytracker: adopt, 1.03.00 -> 1.04.00
Date: Thu, 06 Jul 2023 09:52:33 +0000
Message-ID: <241669.c1623377600@nixpkgs.nixlore.dev>
In-Reply-To: <241669@nixpkgs.nixlore.dev>
References: <241669@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/241669#issuecomment-1623377600
X-GitHub-Login: coderofsalvation
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thank you very much, I've added nix to https://milkytracker.org/downloads

I'd really love nix to be a first-class-citizen for milkytracker development by mentioning a small snippet.
I'm new to nix (but do understand the various benefits, in my current case setting up an easy dev-environment for milkytracker).
Could you perhaps brainstorm with me on the following:

what would a terminal-snippet in milkytracker's README.md look like to setup a dev-environment for milkytracker devs which already have nix installed:

```
$ wget https://github.com/NixOS/nixpkgs/blob/master/pkgs/applications/audio/milkytracker/default.nix # latest
$ ?     # run default.nix (which should install the `*-dev`  version of libraries)
$ mkdir build && cd build && cmake .. && make
$ build/src/tracker/milktracker #profit!
```

What nix would solve in this usecase: devs only need to install nix (which takes care of dependencies like SDL) and we don't have to mention distro-specific plumbing (`apt-get install x y z`  `apk add x y z` and so on).

> if you have other ideas let me know
