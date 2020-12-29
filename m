From: "lejonet" <lejonet@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixosTests.ceph: test bluestore and ceph-volume
Date: Tue, 29 Dec 2020 01:05:40 +0000
Message-ID: <107822.c751911205@nixpkgs.nixlore.dev>
In-Reply-To: <107822@nixpkgs.nixlore.dev>
References: <107822@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107822#issuecomment-751911205
X-GitHub-Login: lejonet
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> What I mean is, the test should probably test both, if we can easily.

Yeah, seeing as at the OSD level, it really shouldn't matter what type of store is being used, testing them in the same test should definitively be doable.
