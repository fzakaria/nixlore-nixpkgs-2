From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [20.09] cifs-utils: fix for CVE-2020-14342
Date: Sun, 31 Jan 2021 18:26:18 +0000
Message-ID: <110215.c770426968@nixpkgs.nixlore.dev>
In-Reply-To: <110215@nixpkgs.nixlore.dev>
References: <110215@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110215#issuecomment-770426968
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Could we not use `fetchpatch` to get this from https://bugzilla.samba.org/attachment.cgi?id=16149 ? We generally try to avoid keeping patches in-tree these days.
