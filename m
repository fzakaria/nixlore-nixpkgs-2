From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] systemd: switch to unified cgroup hierarchy by default
Date: Wed, 18 Nov 2020 23:20:05 +0000
Message-ID: <104094.c730017968@nixpkgs.nixlore.dev>
In-Reply-To: <104094@nixpkgs.nixlore.dev>
References: <104094@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104094#issuecomment-730017968
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I pushed a new version exposing a `systemd.unifiedCgroupHierarchy` option (defaulting to true, adding the kernel cmdline if set to false), that is automatically set to false by hidepid and when docker is enabled.

I still want to some checks for `IOAccounting` and `IPAccounting` to our systemd tests.
