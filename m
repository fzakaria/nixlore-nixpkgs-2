From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] OpenStack: init several clients
Date: Fri, 17 Sep 2021 08:44:12 +0000
Message-ID: <137838.c921620131@nixpkgs.nixlore.dev>
In-Reply-To: <137838@nixpkgs.nixlore.dev>
References: <137838@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/137838#issuecomment-921620131
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@SuperSandro2000 
I'm considering moving openstacksdk tests to passthru.tests. Because it takes *hours* (no kidding) on aarch64 devices. It takes long even on my desktop. >2000 tests is a lot. This shouldn't run for every install. Is it a bad idea?
