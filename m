From: "lejonet" <lejonet@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixosTests.ceph: test bluestore and ceph-volume
Date: Tue, 29 Dec 2020 01:11:16 +0000
Message-ID: <107822.r559347036@nixpkgs.nixlore.dev>
In-Reply-To: <107822@nixpkgs.nixlore.dev>
References: <107822@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107822#pullrequestreview-559347036
X-GitHub-Login: lejonet
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

LGTM

A thing we should probably think about is, if we want to add a ceph-volume test, which is basically just the single node test, but using ceph-volume in different ways. It all depends on how comprehensive we want to cover the ceph-volume tool honestly. Also a thing to be noted is that when using filestore, ceph-volume (at least before) required a journal partition to be defined.

Reviewed-by: lejonet <lejonet@users.noreply.github.com>
