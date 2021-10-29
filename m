From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [21.05] qemu: fix CVE-2021-3527, CVE-2021-3682, CVE-2021-3713
Date: Fri, 29 Oct 2021 23:36:17 +0000
Message-ID: <143303.c955101300@nixpkgs.nixlore.dev>
In-Reply-To: <143303@nixpkgs.nixlore.dev>
References: <143303@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/143303#issuecomment-955101300
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Patches look sensible to me:

 - CVE-2021-3527 - patches two files that have barely changed since 6.0.0, stack to heap change shouldn't really have a visible effect beyond the function.
 - CVE-2021-3682 - again barely any changes since 6.0.0, looks like a fairly obvious oversight in the original function.
 - CVE-2021-3713 - zero changes to this file since 6.0.0, changes only reference fairly locally scoped definitions or symbols which are already used similarly elsewhere in the function.

~Still building for darwin.~ finished as I was typing that. `nixpkgs-review` happy, macos 10.15
