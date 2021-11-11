From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] steam: fix `/etc/resolv.conf` reference in FHS env
Date: Thu, 11 Nov 2021 12:53:20 +0000
Message-ID: <145258.c966278474@nixpkgs.nixlore.dev>
In-Reply-To: <145258@nixpkgs.nixlore.dev>
References: <145258@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/145258#issuecomment-966278474
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> but one could also point /etc/resolv.conf to an arbitrary location in the filesystem.

Wouldn't that be the best solution to follow the symlink by default to whereever it points to? At least this is what I would expect to happen without manually overwriting something.
