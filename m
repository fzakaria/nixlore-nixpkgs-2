From: "lbpdt" <lbpdt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dockerTools.streamLayeredImage: resolve duplicate env vars
Date: Thu, 25 Mar 2021 23:33:17 +0000
Message-ID: <117603.c807729898@nixpkgs.nixlore.dev>
In-Reply-To: <117603@nixpkgs.nixlore.dev>
References: <117603@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117603#issuecomment-807729898
X-GitHub-Login: lbpdt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> You could untar the image and look at the config json, to confirm that it only has the expected entries, so no duplicates.

I added a test that does that.

> Which is exactly why we need to grow the test suite when we discover new requirements like this.

Agreed - I wasn't sure if we wanted this test suite to also cover non-Docker requirements but glad that's the ambition.
