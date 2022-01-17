From: "CRTified" <CRTified@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/adguardhome: Fix #154775, add test
Date: Mon, 17 Jan 2022 00:36:05 +0000
Message-ID: <154791.c1013993447@nixpkgs.nixlore.dev>
In-Reply-To: <154791@nixpkgs.nixlore.dev>
References: <154791@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/154791#issuecomment-1013993447
X-GitHub-Login: CRTified
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for fixing this, @afreakk . I didn't have the time to fix this so far.

I've also added an additional test case that covers the `yaml-merge` codepath by restarting the service. 
While it does not check the success of `yaml-merge` with changed settings, it does at least check whether `yaml-merge` runs successfully.

This should prevent breakage by `yaml-merge` in the future.
