From: "leona-ya" <leona-ya@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] youtrack: 2022.3.65371 -> 2023.1.17582
Date: Sun, 14 May 2023 19:58:44 +0000
Message-ID: <231905.c1546988808@nixpkgs.nixlore.dev>
In-Reply-To: <231905@nixpkgs.nixlore.dev>
References: <231905@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/231905#issuecomment-1546988808
X-GitHub-Login: leona-ya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Additional thoughts:
- YouTrack searches for its config directory by default in the nix store (relative to its binary directory). I didn't find any nicer way to fix this.
- I tested this PR for setting up a new YouTrack and also upgrading from 2022.3. It's somewhat ugly that there're some old files still in `/var/lib/youtrack` after the migration, but I wasn't comfortable with deleting them in the migration.
