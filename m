From: "evils" <evils@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fancontrol: restart service after suspend
Date: Fri, 13 Jan 2023 00:12:10 +0000
Message-ID: <210417.c1381134668@nixpkgs.nixlore.dev>
In-Reply-To: <210417@nixpkgs.nixlore.dev>
References: <210417@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/210417#issuecomment-1381134668
X-GitHub-Login: evils
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

i'll give it a try tomorrow
i did the restart on-failure because it failed to resume after waking my desktop `systemctl suspend`
i'm slightly surprised that that doesn't cover your stand-by case,
but i guess that's just the perils of partially stopping a system xD

i'm also a bit surprised that there's no more direct way to restart a service after suspend
but if this is the best way, then so be it

do maybe add a comment about why we want to restart it after a suspend
