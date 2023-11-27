From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nix-gc: add `perUser` option
Date: Mon, 27 Nov 2023 14:00:55 +0000
Message-ID: <260620.c1827889599@nixpkgs.nixlore.dev>
In-Reply-To: <260620@nixpkgs.nixlore.dev>
References: <260620@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/260620#issuecomment-1827889599
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As a user service, this will require the user to have logged in since reboot or `linger` to have been set up for the user (either manually or through `users.users.<name>.linger`). This may be an acceptable compromise.
