From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cargo-pgrx: 0.9.2 -> 0.9.5
Date: Fri, 09 Jun 2023 14:00:15 +0000
Message-ID: <236732.c1584624586@nixpkgs.nixlore.dev>
In-Reply-To: <236732@nixpkgs.nixlore.dev>
References: <236732@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/236732#issuecomment-1584624586
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That is the idea for the long term, however we cant do this now as timescaledb still depends on the old pgx. As soon as they make the update to pgrx, ill be happy to remove pgx.
Im adding this new pgrx because im trying to package postgresml however im still struggling with missing symbols error
