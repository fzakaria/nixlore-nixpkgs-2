From: "grahamc" <grahamc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linux: enable BPF_UNPRIV_DEFAULT_OFF on 5.10 and later
Date: Fri, 14 Jan 2022 16:32:56 +0000
Message-ID: <154994.r853122969@nixpkgs.nixlore.dev>
In-Reply-To: <154994@nixpkgs.nixlore.dev>
References: <154994@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/154994#pullrequestreview-853122969
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

It'd be good to check with an RM, but I think we should merge this. One of the hard things about this patch is people won't realize the change until they reboot, which many people don't do, which makes rollbacks less likely to fix it.

Reviewed-by: grahamc <grahamc@users.noreply.github.com>
