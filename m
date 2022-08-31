From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] prometheus-sql-exporter: 0.4.4 -> 0.4.5
Date: Wed, 31 Aug 2022 13:16:49 +0000
Message-ID: <189106.c1232926139@nixpkgs.nixlore.dev>
In-Reply-To: <189106@nixpkgs.nixlore.dev>
References: <189106@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189106#issuecomment-1232926139
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Please fix `commit` message. Message title should be `prometheus-sql-exporter: 0.4.4 -> 0.4.5`.
Description of actions can be added as comments (not title) to commit.
Same applies to PR title. (Which I have updated on my own.)

Also notice, `vendorSha256` is not respecting phases order. (move it to after `src` in this case.)
