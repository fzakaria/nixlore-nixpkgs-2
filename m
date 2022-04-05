From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cudaPackages: overhaul of how we package cuda packages
Date: Tue, 05 Apr 2022 18:23:48 +0000
Message-ID: <167016.c1089152464@nixpkgs.nixlore.dev>
In-Reply-To: <167016@nixpkgs.nixlore.dev>
References: <167016@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/167016#issuecomment-1089152464
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Running some hacky-whacky checks until we've got any better:

- Dashboard: https://hercules-ci.com/github/SomeoneSerge/nixpkgs-unfree/jobs/191
- Branch: https://github.com/SomeoneSerge/nixpkgs-unfree/blob/fridh-redist-pr/default.nix#L94

EDIT:
Now that pytorch 1.11 has been merged into master, I canceled the previous job and re-ran it with the new master and [a few fixes](https://github.com/NixOS/nixpkgs/pull/167250/files/4eda7cf9e877d08daf4f26e87097354ec2a1df00..386fb0c3cf119a3bb4b83d2379aa9c3f9cbdd009) merged: https://hercules-ci.com/github/SomeoneSerge/nixpkgs-unfree/jobs/197
