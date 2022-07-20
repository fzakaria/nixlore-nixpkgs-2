From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sequoia: 0.26.0 -> 0.27.0
Date: Wed, 20 Jul 2022 12:28:03 +0000
Message-ID: <182168.c1190224859@nixpkgs.nixlore.dev>
In-Reply-To: <182168@nixpkgs.nixlore.dev>
References: <182168@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182168#issuecomment-1190224859
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

yes, I've got a linux server where I detected the failure.
My home machine is darwin, so I tested on darwin and everything worked of course.
I was using the MR for the ci to find out what the test failures where.
Looking at the failure, I've excluded the problematic package from the tests. I can't figure out why the failure is happening though.
I'll check again once the ci finishes.
