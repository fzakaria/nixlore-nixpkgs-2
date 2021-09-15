From: "ncfavier" <ncfavier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnome.file-roller: avoid wrapping the program twice
Date: Wed, 15 Sep 2021 13:19:01 +0000
Message-ID: <137841.c920011504@nixpkgs.nixlore.dev>
In-Reply-To: <137841@nixpkgs.nixlore.dev>
References: <137841@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/137841#issuecomment-920011504
X-GitHub-Login: ncfavier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, programs wrapped twice see the wrong argv[0] because of a limitation of shebang scripts (and because our wrappers are currently implemented as Bash scripts). https://github.com/NixOS/rfcs/pull/75 should eventually help with that.
