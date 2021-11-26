From: "lsix" <lsix@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gdb: pull upstream fix for gcc-12
Date: Fri, 26 Nov 2021 15:46:17 +0000
Message-ID: <147470.c980068501@nixpkgs.nixlore.dev>
In-Reply-To: <147470@nixpkgs.nixlore.dev>
References: <147470@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147470#issuecomment-980068501
X-GitHub-Login: lsix
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi,

I actually have more question. gcc-12 is not out yet, and is not within `nixpkgs` as a pre-release. In what situation do you have this failure? I am not necessarily opposed to this change, but as gcc-12 is not in `nixpkgs`, I do not see a situation where this build failure can be seen within the packages set.  Am I wrong?

Also, if you include this patch, can you add in your comment a note telling to remove it when bumping to gdb-12 ?  It is usually easier to know that this patch is only referenced in `nixpkgs` for a limited time, this avoid having to check why it does not apply when doing the upgrade.

Thanks.
