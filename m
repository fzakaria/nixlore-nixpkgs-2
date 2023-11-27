From: "will" <will@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] heroku: 7.66.4 -> 8.4.3 (and then 8.7.1)
Date: Mon, 27 Nov 2023 10:23:34 +0000
Message-ID: <256471.c1827552326@nixpkgs.nixlore.dev>
In-Reply-To: <256471@nixpkgs.nixlore.dev>
References: <256471@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/256471#issuecomment-1827552326
X-GitHub-Login: will
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've updated the original commit to use `fetchzip` as suggested. 

I've also pushed a second commit to update to the newer version of `heroku` than was available when I originally made this PR. I figured that leaving it as a second commit rather than changing the version in the original commit was more clear as to what has happened. I wasn't sure if it's better etiquette to open a new PR for a new version bump, or what though.
