From: "lzhang10" <lzhang10@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Non-root ZFS data pool is not imported with -f
Date: Wed, 11 Nov 2020 15:32:37 +0000
Message-ID: <103373.c725490233@nixpkgs.nixlore.dev>
In-Reply-To: <103373@nixpkgs.nixlore.dev>
References: <103373@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/103373#issuecomment-725490233
X-GitHub-Login: lzhang10
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I looked at PR #95751 and I think once merged it will resolve the issue described in this PR. The change on my end will be setting boot.zfs.forceImportAll = true;

I'm closing this one.
