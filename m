From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] cassandra_4: init
Date: Tue, 06 Dec 2022 12:49:55 +0000
Message-ID: <167515.c1339274736@nixpkgs.nixlore.dev>
In-Reply-To: <167515@nixpkgs.nixlore.dev>
References: <167515@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/167515#issuecomment-1339274736
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I have not tested a 3_11 -> 4 migration.

This pr only adds the new package, and does not change any existing installations. More testing should be done when switching `pkgs.cassandra` to 4; a future pr.
