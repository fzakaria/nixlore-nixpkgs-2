From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] update duckdb to 0.9.0
Date: Sun, 01 Oct 2023 10:57:45 +0000
Message-ID: <258203.c1742042740@nixpkgs.nixlore.dev>
In-Reply-To: <258203@nixpkgs.nixlore.dev>
References: <258203@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/258203#issuecomment-1742042740
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @robert-manchester Should we close this PR? #257452 is I think a bit further along.

could merge the two -- #257452 is missing the changes to the duckdb cli python bindings and the duckdb_engine that are in this change. most are minor but the build changed a bit for duckdb and #257452 is not getting any extensions built in except for parquet and jemalloc, despite the cmake flags.
