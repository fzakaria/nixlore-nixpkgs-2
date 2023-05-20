From: "euank" <euank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] k3s_1_24: 1.24.10+k3s1 -> 1.24.12+k3s1
Date: Sat, 20 May 2023 07:41:35 +0000
Message-ID: <225562.c1555808724@nixpkgs.nixlore.dev>
In-Reply-To: <225562@nixpkgs.nixlore.dev>
References: <225562@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225562#issuecomment-1555808724
X-GitHub-Login: euank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For older versions of k3s, we had to set `systemd.enableUnifiedCgroupHierarchy = false`.

That could be worth trying. If that fixes it, we can update the test to set that for this k3s version.

We could also try 1.24.13 and see if that fixes it, though the changelog doesn't look like it has anything related.
