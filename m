From: "cole-h" <cole-h@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] coreutils: skip failing test
Date: Tue, 09 Nov 2021 18:21:53 +0000
Message-ID: <145097.c964414916@nixpkgs.nixlore.dev>
In-Reply-To: <145097@nixpkgs.nixlore.dev>
References: <145097@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/145097#issuecomment-964414916
X-GitHub-Login: cole-h
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Maybe I misunderstood your comment, but I thought you were implying that the issue is compression related. But, since the tests failed on ofborg (I'm unaware of it failing on anybody else's end), and ofborg's new ZFS-on-root configuration does have compression enabled, I thought it would be a good clarification that, at least, the ofborg issue is not compression related. (Additionally, I and at least one other ran the check successfully on ZFS systems with compression enabled.)

I attempted to debug, but didn't get very far. Attempting to run the `lib-test` eval check on a machine where it previously failed, succeeded.
