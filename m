From: "martinetd" <martinetd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] linuxKernel.kernels: updates
Date: Mon, 31 Oct 2022 12:02:54 +0000
Message-ID: <198777.c1296986711@nixpkgs.nixlore.dev>
In-Reply-To: <198777@nixpkgs.nixlore.dev>
References: <198777@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/198777#issuecomment-1296986711
X-GitHub-Login: martinetd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Additionally, this reverts the revert of the pahole bump, since 5.10 should be fixed now

cheers -- I intended to do that after kernel update but if you do it that works for me as well :)

Note kernel 5.19 will no longer build -- the patch has not been backported to 5.19, and 5.19 is EOL so will no longer get any update.
We could patch it manually but I guess at this point it's just a security hole waiting to happen so it could be removed? If we want to keep 5.19 around a while longer, pahole should be held back until we remove it.

5.10 should build with patches included in 5.10.151, and all other kernels were also building fine from what I could see.
