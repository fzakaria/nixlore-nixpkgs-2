From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [21.11] collectd: disable xen plugin after xen was marked as insecure.
Date: Thu, 03 Feb 2022 20:18:58 +0000
Message-ID: <157292.c1029365153@nixpkgs.nixlore.dev>
In-Reply-To: <157292@nixpkgs.nixlore.dev>
References: <157292@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/157292#issuecomment-1029365153
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The 2nd commit lacks a cherry pick -x commit reference. Is it backported from master? If so, please use git cherry-pick -x, else please comment why it is a direct commit to release-21.11 and not going through master.

It is not a backport. xen is not marked as insecure on unstable.
