From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] firefox: add pgo support
Date: Wed, 23 Mar 2022 17:32:41 +0000
Message-ID: <164646.c1076613539@nixpkgs.nixlore.dev>
In-Reply-To: <164646@nixpkgs.nixlore.dev>
References: <164646@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/164646#issuecomment-1076613539
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Builds, but won't start.
> 
> ```
> ❯ ./result/bin/firefox -P
> Couldn't load XPCOM.
> ```

This problem seems gone in the latest iteration. I think we have arrived. Will work on the commit message a bit later and keep this separate from #165161 to not intermingle too many changes into one PR.
