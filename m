From: "eigengrau" <eigengrau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nodePackages.@mockoon/cli: init at 4.1.0
Date: Tue, 29 Aug 2023 05:28:53 +0000
Message-ID: <252081.c1696791122@nixpkgs.nixlore.dev>
In-Reply-To: <252081@nixpkgs.nixlore.dev>
References: <252081@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/252081#issuecomment-1696791122
X-GitHub-Login: eigengrau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`node-packages.nix` is currently conflicted due to having been generated on a previous state of master. How do we usually handle MRs for nodePackages? I could run `generate.sh` again, but it might be out of date with master again by the time someone can look at the MR and merge it. Given the very long time it takes to run it I’d like to avoid running it redundantly.
