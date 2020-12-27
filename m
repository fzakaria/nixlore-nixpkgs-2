From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hedgedoc: 1.7.0 -> 1.7.1 (fixes CVE-2020-26286 and CVE-2020-26287)
Date: Sun, 27 Dec 2020 22:27:11 +0000
Message-ID: <107762.c751523263@nixpkgs.nixlore.dev>
In-Reply-To: <107762@nixpkgs.nixlore.dev>
References: <107762@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107762#issuecomment-751523263
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm in favor of a backport:

* there's an actual migration path for the rename implemented by @WilliButz. It will be needed earlier than anticipated, but it still means that no actual action is needed (AFAIU).
* I'd actually consider it dangerous to attempt a backport of relevant patches in such a complex JS-based codebase.
