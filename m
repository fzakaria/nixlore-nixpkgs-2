From: "n3oney" <n3oney@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/lemmy: misc improvements
Date: Wed, 14 Jun 2023 21:12:19 +0000
Message-ID: <236295.c1591991897@nixpkgs.nixlore.dev>
In-Reply-To: <236295@nixpkgs.nixlore.dev>
References: <236295@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/236295#issuecomment-1591991897
X-GitHub-Login: n3oney
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hello, I'm trying to test this module by replacing the default nixpkgs one with this one, and I can't get it to run. I get this error now:
`lemmy_server[237548]: thread 'main' panicked at 'Error connecting to postgres://lemmy:password@/run/postgresql:5432/lemmy', crates/db_schema/src/utils.rs:161:56`

The error in postgresql logs is `database "run/postgresql:5432/lemmy" does not exist`, which feels like the connector is misunderstanding the unix socket path...

Is this normal? What have I done wrong?
Thanks

For now, I'll just manually set the database.
