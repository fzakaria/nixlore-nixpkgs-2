From: "bachp" <bachp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] libredirect: Fix redirects not working for subprocesses
Date: Fri, 03 Sep 2021 20:29:03 +0000
Message-ID: <124157.c912793108@nixpkgs.nixlore.dev>
In-Reply-To: <124157@nixpkgs.nixlore.dev>
References: <124157@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124157#issuecomment-912793108
X-GitHub-Login: bachp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@nh2 I rebase on current master and did a force push

@jtojnar I added a test that executes the test as a subprocess. I also verified that the test failed without this change.
