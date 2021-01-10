From: "pjones" <pjones@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/acme: Backport account missing fixes
Date: Sun, 10 Jan 2021 22:16:32 +0000
Message-ID: <107769.c757553452@nixpkgs.nixlore.dev>
In-Reply-To: <107769@nixpkgs.nixlore.dev>
References: <107769@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107769#issuecomment-757553452
X-GitHub-Login: pjones
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@m1cr0man It looks like running the service again fixes the issue.  I walked away from my computer for a bit and when I returned the services were fine.  The normal timer must have kicked them off and resolved the issue.

I'd like to offer whatever help I can provide to get this all nailed down.  For my own sanity I really need updates from NixOS 20.09 to be stable.  I'm happy to write tests, help work on the ACME module, or whatever else needs to be done.
