From: "leona-ya" <leona-ya@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] youtrack: 2022.3.65371 -> 2023.1.17582
Date: Sat, 27 May 2023 08:55:35 +0000
Message-ID: <231905.c1565288045@nixpkgs.nixlore.dev>
In-Reply-To: <231905@nixpkgs.nixlore.dev>
References: <231905@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/231905#issuecomment-1565288045
X-GitHub-Login: leona-ya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> and then taking care of the state migration.

I'm not sure what the best way for this is. For postgres this is easy as there's `pg_upgrade` and loads of documentation with scripts. I would like to provide something similar to allow easy upgrades. As far as I understand your comment, this should not be part of the module, but is there some point in the docs? Additionally at least I don't like the upstream way (at least for the upgrade 2022.3 -> 2023.1) to make a backup and then restore it in the new installer.
