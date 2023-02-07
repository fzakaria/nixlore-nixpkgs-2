From: "Janik-Haag" <Janik-Haag@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qdmr: fixup
Date: Tue, 07 Feb 2023 06:12:54 +0000
Message-ID: <214982.c1420253066@nixpkgs.nixlore.dev>
In-Reply-To: <214982@nixpkgs.nixlore.dev>
References: <214982@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/214982#issuecomment-1420253066
X-GitHub-Login: Janik-Haag
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tested the module, the line with the group actually just doesn't have any effect in a multiuser environment, not here nor in the Wireshark package and just gives you the information which group you need. There apparently also is no other way to do that since you don't know the username of the user installing the package. The discription changes are basically just beauty changes because I were already opening a PR. The commits after that where me forgetting to exec the documentation script, and getting asked to make the description uniform.
TLDR: This PR doesn't have any effect in a multi user env and is just beautiy changes. In a single user env the user should now automatically get added to the plugdev group
