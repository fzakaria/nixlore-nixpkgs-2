From: "zowoq" <zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] go: move common implementation to generic.nix
Date: Sat, 23 Sep 2023 22:10:19 +0000
Message-ID: <256961.c1732420010@nixpkgs.nixlore.dev>
In-Reply-To: <256961@nixpkgs.nixlore.dev>
References: <256961@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/256961#issuecomment-1732420010
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Is there any public discussion available regarding this?

It has been proposed on random go-related PRs a few times so it is public but it has never really much of a discussion and probably not easy to find.

With distpack changes making the install much simpler I do see a benefit in moving to the generic.nix style for future versions but not for 1.18, 1.19, 1.20.
