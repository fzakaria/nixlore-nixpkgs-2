From: "lucasew" <lucasew@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: cockpit: certificates inside /etc/cockpit/ws-certs.d are deleted by systemd-tmpfiles
Date: Sat, 12 Dec 2026 22:06:10 +0000
Message-ID: <601385.c7660821844@nixpkgs.nixlore.dev>
In-Reply-To: <601385@nixpkgs.nixlore.dev>
References: <601385@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/601385#issuecomment-7660821844
X-GitHub-Login: lucasew
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261212220610.V6ysREp3o-iKdFAuA0fJhdDE87rR69jCdWQdgEmPP44@z>

I actually don't know. I probably didn't note that because the cockpit cert is self-signed anyway.

Can you add a test case in the NixOS test and push the fix?
