From: "leona-ya" <leona-ya@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/paperless: fix start with latest systemd
Date: Thu, 05 Oct 2023 08:04:59 +0000
Message-ID: <259056.c1748330331@nixpkgs.nixlore.dev>
In-Reply-To: <259056@nixpkgs.nixlore.dev>
References: <259056@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/259056#issuecomment-1748330331
X-GitHub-Login: leona-ya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The test passes for me. The changes look good but I'd like to ensure that we aren't breaking the optional redis support that previously had some unit configurations. Can you add that as another configuration within the same nixos test or add another?

Actually redis support is already tested: Redis is not optional, but necessary for the task queue. I added an additional test, tetsing that the optional postgres connection works.
