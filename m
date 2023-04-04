From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] chickenPackages_5: overhaul ecosystem
Date: Tue, 04 Apr 2023 16:02:17 +0000
Message-ID: <206949.c1496232958@nixpkgs.nixlore.dev>
In-Reply-To: <206949@nixpkgs.nixlore.dev>
References: <206949@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/206949#issuecomment-1496232958
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Are there any ways we can measure the evaluation time of importTOML ?

I don't know off the top of my head.  It just worries me a little that importTOML is hardly used, while most similar 'lock' files are generated as nix.  Anyway, don't worry about it unless someone else has concerns.
