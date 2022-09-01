From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nextcloud: wait for postgresql.service
Date: Thu, 01 Sep 2022 16:44:01 +0000
Message-ID: <189300.r1093739629@nixpkgs.nixlore.dev>
In-Reply-To: <189300@nixpkgs.nixlore.dev>
References: <189300@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189300#pullrequestreview-1093739629
X-GitHub-Login: pennae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

such a dependency should not be added indiscriminately. the db may be running on another host, depending on a local db can spuriously delay this service, take it down, or reactivate an unrelated service that was explicitly stopped by the admin.
