From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] treewide: change the occurrences of "name" to "pname-version"
Date: Mon, 23 Nov 2020 13:45:02 +0000
Message-ID: <104662.c732170898@nixpkgs.nixlore.dev>
In-Reply-To: <104662@nixpkgs.nixlore.dev>
References: <104662@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104662#issuecomment-732170898
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There are some rare but noteworthy exceptions.
Lomiri still uses the old unity8 name in their repos: https://github.com/ubports/unity8

For now my concerns are
- changing name to pname-version;
- parameterize references to name and version (example: `url = http://example.org/beautiful-software-1.5.gz;` should be `url=http://example.org/${pname}-${version}.gz`)
