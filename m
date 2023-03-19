From: "9ary" <9ary@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wine-nine-standalone: init at 0.9
Date: Sun, 19 Mar 2023 19:22:55 +0000
Message-ID: <220853.c1475372717@nixpkgs.nixlore.dev>
In-Reply-To: <220853@nixpkgs.nixlore.dev>
References: <220853@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/220853#issuecomment-1475372717
X-GitHub-Login: 9ary
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Change of plans, I've submitted a couple of PRs upstream that address all my previous concerns and should eliminate the need for a setup script entirely. Things are now handled by a wrapper package that sets WINEDLLPATH. Let's at least wait until upstream changes are merged before merging this to avoid unnecessary breaking changes.

I wonder though, maybe it's better to add a function to Wine packages similar to `python.withPackages`? Regardless of that I see wineasio could benefit from the same structure so I can submit a PR for that as well.
