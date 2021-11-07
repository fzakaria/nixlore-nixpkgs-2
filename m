From: "r-burns" <r-burns@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] awesome-lint: init at v0.18.0
Date: Sun, 07 Nov 2021 01:24:39 +0000
Message-ID: <144938.c962535444@nixpkgs.nixlore.dev>
In-Reply-To: <144938@nixpkgs.nixlore.dev>
References: <144938@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144938#issuecomment-962535444
X-GitHub-Login: r-burns
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Heads up that this now conflicts because your other nodePackages PR got merged.

Also, this is a bit of a "dark nixpkgs" tip, but if you are annoyed by merge conflicts you can just add the package you want to node-packages.json and let it get added next time someone else generates the .nix file.
