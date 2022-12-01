From: "Mindavi" <Mindavi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: mark packages that never built ok broken
Date: Thu, 01 Dec 2022 22:26:31 +0000
Message-ID: <203997.c1334527010@nixpkgs.nixlore.dev>
In-Reply-To: <203997@nixpkgs.nixlore.dev>
References: <203997@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/203997#issuecomment-1334527010
X-GitHub-Login: Mindavi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Marking as draft since there's some things in here that have multiple versions of which some are working and some aren't. Pointers on how to find those (ideally without an expensive full eval) would be welcome :smile: ). I guess the alternative would be to do an actual full eval and just filter any out that affect > 1 attribute for manual consideration.
