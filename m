From: "lovesegfault" <lovesegfault@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] beets: 1.4.9 -> unstable-2020-12-22
Date: Sun, 03 Jan 2021 00:25:16 +0000
Message-ID: <108275.c753548410@nixpkgs.nixlore.dev>
In-Reply-To: <108275@nixpkgs.nixlore.dev>
References: <108275@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108275#issuecomment-753548410
X-GitHub-Login: lovesegfault
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Mhhmm… Any chance we could just cherry-pick https://github.com/beetbox/beets/pull/3056/files?

We could if all we wanted was to get rid of bs1770gain. There is, however, another big issue here which is `beets` basically doesn't do releases anymore, so regardless we should have a `beetsUnstable` package that tracks master. 

It's pretty much the only way of having up-to-date beets at this point.
