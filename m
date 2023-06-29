From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `matrix-synapse` 1.86.0 unable to launch: `sqlite3.IntegrityError: UNIQUE constraint failed: temp_user_filters.user_id`
Date: Thu, 29 Jun 2023 14:06:30 +0000
Message-ID: <239833.c1613246242@nixpkgs.nixlore.dev>
In-Reply-To: <239833@nixpkgs.nixlore.dev>
References: <239833@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/239833#issuecomment-1613246242
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Indeed. Presumably this works fine when not upgrading a database so a test for this would be tricky to implement.

Well, upgrades are of course tested by maintainers before merging this. However, we all use postgres I guess.
