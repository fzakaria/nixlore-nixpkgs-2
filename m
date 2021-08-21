From: "danderson" <danderson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ZFS kernel panic in 21.05
Date: Sat, 21 Aug 2021 22:48:34 +0000
Message-ID: <134914.c903185137@nixpkgs.nixlore.dev>
In-Reply-To: <134914@nixpkgs.nixlore.dev>
References: <134914@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/134914#issuecomment-903185137
X-GitHub-Login: danderson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For reference: https://github.com/openzfs/zfs/pull/12346 is a PR that backports two critical fixes (the crash mentioned above, and a persistent data corruption bug) for a prospective 2.0.6. It's not clear yet whether a 2.0.6 will actually happen, but that's the current upstream status.
