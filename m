From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] oreo-cursors-plus: init at unstable-2023-06-05
Date: Wed, 01 Nov 2023 18:53:23 +0000
Message-ID: <258995.c1789483136@nixpkgs.nixlore.dev>
In-Reply-To: <258995@nixpkgs.nixlore.dev>
References: <258995@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/258995#issuecomment-1789483136
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Currently the package definition is not referenced anywhere. I recommend moving it to the `pkgs/by-name` directory structure. (Alternatively, you would need to add it to `pkgs/top-level/all-packages.nix`.)

See https://github.com/NixOS/nixpkgs/tree/master/pkgs#quick-start-to-adding-a-package (step 2)
