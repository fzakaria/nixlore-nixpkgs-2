From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/tests: add missing tests
Date: Sun, 23 Jan 2022 20:23:08 +0000
Message-ID: <156314.c1019559985@nixpkgs.nixlore.dev>
In-Reply-To: <156314@nixpkgs.nixlore.dev>
References: <156314@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/156314#issuecomment-1019559985
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Interestingly some packages already referred to tests which were not present in nixosTests:

maybe ofborg does not label "passthru.tests does not evaluate" as a failure (because most packages don't have one at all) so people don't notice it
