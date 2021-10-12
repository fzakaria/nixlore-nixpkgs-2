From: "jraygauthier" <jraygauthier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] teamviewer: fix #96633, #44307 and #97148 + 15.15.5 -> 15.18.5 -> 15.22.3
Date: Tue, 12 Oct 2021 14:56:51 +0000
Message-ID: <140076.c941091651@nixpkgs.nixlore.dev>
In-Reply-To: <140076@nixpkgs.nixlore.dev>
References: <140076@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140076#issuecomment-941091651
X-GitHub-Login: jraygauthier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> this patch reduces duplication and add coreutils to fix #97148

Done in c55bc5bfd3377d54f5b6153d09c033cceadfcc05 and 4fb188e1d190f2e08053dba3e2e95fff1e29183a.

Retested the whole thing with these 2 new patches after clearing `/var/lib/teamviewer`. Everything still work fine.
