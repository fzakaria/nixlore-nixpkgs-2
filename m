From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lemmy: 0.17.2 -> 0.17.3
Date: Tue, 06 Jun 2023 17:03:08 +0000
Message-ID: <236266.c1579142500@nixpkgs.nixlore.dev>
In-Reply-To: <236266@nixpkgs.nixlore.dev>
References: <236266@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/236266#issuecomment-1579142500
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We pinned to node14 at the time because node16 was relatively new and there were a lot of failures with it. Lots of time has passed, so its fine to switch the pin to node 18 (if upstream js using this)
Not pinning might lead to problems down the line when node is upgraded from 18 to 20
