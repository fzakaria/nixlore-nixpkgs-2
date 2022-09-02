From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nextcloud: wait for postgresql.service
Date: Fri, 02 Sep 2022 01:18:32 +0000
Message-ID: <189300.c1234960509@nixpkgs.nixlore.dev>
In-Reply-To: <189300@nixpkgs.nixlore.dev>
References: <189300@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189300#issuecomment-1234960509
X-GitHub-Login: pennae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

we didn't mean to say "don't do this" if it came across like that. depending on the postgres service is totally fine if it's restricted to cases where the database is known to run on localhost (other services have such checks and dependencies in place too).
