From: "oddlama" <oddlama@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/kanidm: add basic provisioning
Date: Mon, 11 Mar 2024 15:46:27 +0000
Message-ID: <251598.c1988759059@nixpkgs.nixlore.dev>
In-Reply-To: <251598@nixpkgs.nixlore.dev>
References: <251598@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/251598#issuecomment-1988759059
X-GitHub-Login: oddlama
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Alright, I've added extensive tests now, this should be good to go. One thing I noticed is that orphaned claim maps cannot be reliably removed right now, since the required output has only been recently added to kanidm (2 weeks ago). So we need to wait for v1.1.0-rc.17 for that to work, but it doesn't impact any other functionality. I put a comment in the testing code so we can enable the test case once the next version is released.
