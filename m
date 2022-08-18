From: "jappeace" <jappeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/keter: init at 2.0.1
Date: Thu, 18 Aug 2022 10:19:03 +0000
Message-ID: <162484.c1219312492@nixpkgs.nixlore.dev>
In-Reply-To: <162484@nixpkgs.nixlore.dev>
References: <162484@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/162484#issuecomment-1219312492
X-GitHub-Login: jappeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If by instance you mean a separate nixos virtualization, then we don't have that right now. Our setup is a single monolith nixos, and keter facilitates the switching. 
The A/B setup you mentioned would require some automation around deciding where to deploy to (the waiting), which is now handled by keter. (we'd also have to put the database on a separate machine as well and connect to that from the app, making things harder)
I think this keter setup is quite simple in terms of ops, 
and since keter is a fairly old piece of software we assumed it was production ready. Unlike making our own scripts for automated A/B deployment, which would require debugging etc.

----

>  Hopefully not going to give up on this before you since you seem to have pretty incredible amounts of patience even as I pick apart every other line and point at the smallest things.

Take your time, I take long breaks as well, I just come back to this once every so many weeks since it's on my list of things I need to upstream.
