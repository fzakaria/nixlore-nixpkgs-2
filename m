From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nodePackages.node2nix: backport patch to reduce derivation sizes
Date: Tue, 16 Nov 2021 13:00:35 +0000
Message-ID: <142319.c970249891@nixpkgs.nixlore.dev>
In-Reply-To: <142319@nixpkgs.nixlore.dev>
References: <142319@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142319#issuecomment-970249891
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tested the following builds manually:

- [x] sage
- [x] reavel-md
- [x] lumo
- [x] fast-cli
- [x] python3Packages.jupyterhub
  - [x] python3Packages.batchspawner
  - [x] python3Packages.dockerspawner
  - [x] python39Packages.jupyterhub-ldapauthenticator
  - [x] python39Packages.jupyterhub-systemdspawner
  - [x] python39Packages.jupyterhub-tmpauthenticator
- [x] python3Packages.oauthenticator
- [ ] teck-programmer :x:  (broken on master)

So … flaky nixpkgs-review. This PR is ready IMO.
