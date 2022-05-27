From: "Mindavi" <Mindavi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/43] treewide: start marking packages broken
Date: Fri, 27 May 2022 19:23:46 +0000
Message-ID: <173671.c1139963482@nixpkgs.nixlore.dev>
In-Reply-To: <173671@nixpkgs.nixlore.dev>
References: <173671@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/173671#issuecomment-1139963482
X-GitHub-Login: Mindavi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The script in pkgs/common-updater/scripts/mark-broken seems useful, with some hacking the output of the tool I made can be pushed in there and mark the relevant packages broken. Mainly the platforms need to be handled properly rather than saying `broken = true`.
