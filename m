From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `matrix-synapse` 1.86.0 unable to launch: `sqlite3.IntegrityError: UNIQUE constraint failed: temp_user_filters.user_id`
Date: Wed, 05 Jul 2023 17:59:40 +0000
Message-ID: <239833.c1622227489@nixpkgs.nixlore.dev>
In-Reply-To: <239833@nixpkgs.nixlore.dev>
References: <239833@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/239833#issuecomment-1622227489
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

E.g. in https://matrix-org.github.io/synapse/latest/setup/installation.html#using-postgresql, but also at the very top is a brief note: https://matrix-org.github.io/synapse/latest/usage/configuration/config_documentation.html.

> Maybe we should add a services.matrix-synapse.YesIWantToUseSqliteThisIsNotAProductionServer to at least notify old stateVersion users that their database is not production capable.

Adding a note to the manual is fine, but I don't think we should implement safe-guards for _every single_ thing people might do wrong. This is IMHO not our responsibility as maintainers anymore.
