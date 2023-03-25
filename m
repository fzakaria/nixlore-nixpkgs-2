From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ceph: 16.2.10 -> 17.2.5
Date: Sat, 25 Mar 2023 12:02:25 +0000
Message-ID: <219493.c1483806619@nixpkgs.nixlore.dev>
In-Reply-To: <219493@nixpkgs.nixlore.dev>
References: <219493@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/219493#issuecomment-1483806619
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> We should really do some trick with state version to prevent the automated major update breaking the ceph cluster.

That would mean maintaining multiple ceph builds, which is expensive, especially when no one maintains them.
