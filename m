From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linux-pam: don't create dangling symlink during build
Date: Thu, 27 Jan 2022 08:37:49 +0000
Message-ID: <153104.c1022970336@nixpkgs.nixlore.dev>
In-Reply-To: <153104@nixpkgs.nixlore.dev>
References: <153104@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153104#issuecomment-1022970336
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm, so I expect they're trying to use `${pam}/bin/unix_chkpwd` directly instead of the wrapper from `$PATH`.  Maybe it will be best to revert back to using that symlink hack?
