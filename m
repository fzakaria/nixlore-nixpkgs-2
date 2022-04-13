From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nodePackages: add ts-node
Date: Wed, 13 Apr 2022 11:39:49 +0000
Message-ID: <168297.c1097949292@nixpkgs.nixlore.dev>
In-Reply-To: <168297@nixpkgs.nixlore.dev>
References: <168297@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/168297#issuecomment-1097949292
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

yeah, I guees so.
I tried to look at every place a node packages should be, and the only 2 places appart from node-packages you have changed already.
I guess we can't get the ci to pass if it's not generated.
There should only be conflict if someone is trying to update it. I can't imagine that many people trying to go through the pain of updating node-packages, it's weird.
let's regenerate and hope for the best.
I'll stay close to be ready to merge as soon as it's good.
