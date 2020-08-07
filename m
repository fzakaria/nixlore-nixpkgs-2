From: "acowley" <acowley@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rocclr: fix build (no OpenCL library is required)
Date: Fri, 07 Aug 2020 15:38:44 +0000
Message-ID: <94871.c670578272@nixpkgs.nixlore.dev>
In-Reply-To: <94871@nixpkgs.nixlore.dev>
References: <94871@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94871#issuecomment-670578272
X-GitHub-Login: acowley
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Something I noticed when fixing this in the overlay is that there is a warning or error printed by the `cmake` `setup-hook.sh`. It can be fixed by setting a variable in the derivation, but it’s a bit worrying. I fixed it in the overlay, but I’ll back out my changes to adopt yours regarding this fix and ping you on a PR for just that change.
