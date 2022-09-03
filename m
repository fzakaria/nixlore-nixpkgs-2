From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/*: deprecate docbook option docs
Date: Sat, 03 Sep 2022 15:08:04 +0000
Message-ID: <189318.c1236139620@nixpkgs.nixlore.dev>
In-Reply-To: <189318@nixpkgs.nixlore.dev>
References: <189318@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189318#issuecomment-1236139620
X-GitHub-Login: pennae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

softened the deprecation policy a lot and added a check for manual equivalence by build type to the CI workflows. haven't added a test yet (not sure what the best way to do this would be). for now this probably shouldn't be a channel blocker, it doesn't seem quite important enough for that—once we're on the last stretch to removing docbook that would be a good thing to do though.
