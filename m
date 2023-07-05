From: "D4ndellion" <D4ndellion@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `matrix-synapse` 1.86.0 unable to launch: `sqlite3.IntegrityError: UNIQUE constraint failed: temp_user_filters.user_id`
Date: Wed, 05 Jul 2023 16:35:47 +0000
Message-ID: <239833.c1622111083@nixpkgs.nixlore.dev>
In-Reply-To: <239833@nixpkgs.nixlore.dev>
References: <239833@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/239833#issuecomment-1622111083
X-GitHub-Login: D4ndellion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> SQLite is only acceptable for testing purposes
> SQLite should not be used in
a production server

Maybe we should add a `services.matrix-synapse.YesIWantToUseSqliteThisIsNotAProductionServer` to at least notify old `stateVersion` users that their database is not production capable.

As an aside I feel bad for @dandellion who keeps getting mentioned in issues instead of me >.>
