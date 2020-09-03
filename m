From: "andersk" <andersk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cryptsetup, lvm2, systemd: Break cyclic dependency at a different point
Date: Thu, 03 Sep 2020 19:10:39 +0000
Message-ID: <97008.c686702196@nixpkgs.nixlore.dev>
In-Reply-To: <97008@nixpkgs.nixlore.dev>
References: <97008@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97008#issuecomment-686702196
X-GitHub-Login: andersk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@FRidh I had squashed the commits because it doesn’t make sense to do one without the other, and I don’t like leaving behind bad intermediate states for future `git bisect`ers to trip on. Separated now, but are you sure that’s what we want?
