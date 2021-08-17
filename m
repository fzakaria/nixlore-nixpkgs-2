From: "guibou" <guibou@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Ghc 9.2
Date: Tue, 17 Aug 2021 08:14:34 +0000
Message-ID: <124999.c900090573@nixpkgs.nixlore.dev>
In-Reply-To: <124999@nixpkgs.nixlore.dev>
References: <124999@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124999#issuecomment-900090573
X-GitHub-Login: guibou
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@sternenseemann I've pushed a new version without the changes to `withPackages`:

- updated from alpha2 to rc1
- backported changes from the other files.

Right now, the file `9.2.1.nix` is just the same as `9.0.1.nix` with `version` and `src` updated. The `configuration-ghc-9.2.x.nix` is strictly the same as the one for `9.0`, I propose to update it progressively as long as user will start to use ghc 9.2. I know that peti was used to build a huge subset of hackage in order to configure this file, however I cannot do that here.
