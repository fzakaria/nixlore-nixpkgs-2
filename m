From: "willcohen" <willcohen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] proj: 8.2.1 -> 9.0.0
Date: Thu, 28 Apr 2022 18:45:38 +0000
Message-ID: <164879.c1112543977@nixpkgs.nixlore.dev>
In-Reply-To: <164879@nixpkgs.nixlore.dev>
References: <164879@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/164879#issuecomment-1112543977
X-GitHub-Login: willcohen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@dotlambda looks like the broken-on-linux-only turns out to be correct. all the remaining broken darwin packages were broken on hydra master, so i think it's safe to generally conclude that proj isn't the fault. that said, since they're all python i hesitate to mark anything else broken on darwin since i suspect it's a more underlying python issue in general.
