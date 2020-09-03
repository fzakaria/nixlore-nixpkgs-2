From: "andersk" <andersk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cryptsetup, lvm2, systemd: Break cyclic dependency at a different point
Date: Thu, 03 Sep 2020 19:47:30 +0000
Message-ID: <97008.c686718959@nixpkgs.nixlore.dev>
In-Reply-To: <97008@nixpkgs.nixlore.dev>
References: <97008@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97008#issuecomment-686718959
X-GitHub-Login: andersk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah, that’s my feeling—a “logical unit” is a minimal change that makes sense independently given its before and after states, not a mechanical step along the historical chain of development between more distant states. Squashed again.
