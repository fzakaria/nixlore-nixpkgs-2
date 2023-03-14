From: "lilyinstarlight" <lilyinstarlight@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] discordo: init at unstable-2023-04-07
Date: Tue, 14 Mar 2023 01:07:15 +0000
Message-ID: <210667.c1467190844@nixpkgs.nixlore.dev>
In-Reply-To: <210667@nixpkgs.nixlore.dev>
References: <210667@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/210667#issuecomment-1467190844
X-GitHub-Login: lilyinstarlight
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Do you think you could bump this to a newer commit? I think it's probably merge-ready

Also if you want to learn something cool for automating the updates, you can add `unstableGitUpdater` to the file args and add `passthru.updateScript = unstableGitUpdater { };` to the derivation, and then r-ryantm should occasionally pick up updates automatically and you can run the update script manually like `nix-shell maintainers/scripts/update.nix --argstr commit true --argstr package discordo`
