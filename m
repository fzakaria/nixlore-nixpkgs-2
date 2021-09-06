From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/27] pythonPackages.openstack: init
Date: Mon, 06 Sep 2021 02:25:29 +0000
Message-ID: <136825.c913291647@nixpkgs.nixlore.dev>
In-Reply-To: <136825@nixpkgs.nixlore.dev>
References: <136825@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136825#issuecomment-913291647
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think we should begin with getting both stestr and openstack-hacking into #136470 and solve the infinite recursion situation and then build upon that.

Since python breaks so easily I would strongly recommend to setup a proper check phase on every package, so we run the upstream test suites, if any exists.
