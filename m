From: "nikstur" <nikstur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] botan3: init at 3.1.1
Date: Wed, 19 Jul 2023 09:55:45 +0000
Message-ID: <244212.r1536730850@nixpkgs.nixlore.dev>
In-Reply-To: <244212@nixpkgs.nixlore.dev>
References: <244212@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/244212#pullrequestreview-1536730850
X-GitHub-Login: nikstur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Looks like botan3 doesn't build on darwin (macos) anymore: https://logs.ofborg.org/?key=nixos/nixpkgs.244212&attempt_id=20961051-b956-4926-975b-1ae6ce2a694c

I don't think that it fundamentally doesn't so lets add darwin to `meta.badPlatforms`. Unless you have a Mac and want to try to fix it of course.
