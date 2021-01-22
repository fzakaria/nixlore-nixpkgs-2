From: "davidak" <davidak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: move "unstable" from version to pname
Date: Fri, 22 Jan 2021 08:35:39 +0000
Message-ID: <110442.c765235744@nixpkgs.nixlore.dev>
In-Reply-To: <110442@nixpkgs.nixlore.dev>
References: <110442@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110442#issuecomment-765235744
X-GitHub-Login: davidak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>Changing the pname affects nix-env users.

so they don't get updates for installed packages, because the name does not exist anymore? that would be indeed very bad.

with the current rules, that would happen every time a package switches from stable to unstable release and the other way around

and i'm not sure if nix would update a package if the version changes from 0.5 to 2021-01-05

this one time i didn't question the existing rules, but it looks like i should :grimacing: 

so, how can we get to a consistent state from here. nixpkgs is a mess
