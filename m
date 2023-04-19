From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kitty: 0.27.1 -> 0.28.1
Date: Wed, 19 Apr 2023 19:44:45 +0000
Message-ID: <226297.c1515284320@nixpkgs.nixlore.dev>
In-Reply-To: <226297@nixpkgs.nixlore.dev>
References: <226297@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/226297#issuecomment-1515284320
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've removed the bash update script, as @lilyinstarlight pointed out that the latest nix-update could work with this python/go package. Split go-modules into its own attribute and verified the vendor hash is now updated by nix-update.
