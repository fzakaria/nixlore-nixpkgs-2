From: "dnr" <dnr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pam_mount: update to add support for LUKS2
Date: Fri, 04 Dec 2020 18:05:40 +0000
Message-ID: <100552.c738933143@nixpkgs.nixlore.dev>
In-Reply-To: <100552@nixpkgs.nixlore.dev>
References: <100552@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/100552#issuecomment-738933143
X-GitHub-Login: dnr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm. It looks like someone made a separate pr (#102934), after mine, that fixes this in a different way (checks in a patch rather than fetching from git). I did it that way because the manual discourages checking in patches if the code is available upstream. Ah well.

It looks like upstream has released 2.17 now, including this fix, so I'll make another PR to use that instead.
