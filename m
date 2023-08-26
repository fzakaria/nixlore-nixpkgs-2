From: "getchoo" <getchoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] [Backport release-23.05] prismlauncher: add some missing dependencies
Date: Sat, 26 Aug 2023 16:48:30 +0000
Message-ID: <249776.r1596951568@nixpkgs.nixlore.dev>
In-Reply-To: <249776@nixpkgs.nixlore.dev>
References: <249776@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/249776#pullrequestreview-1596951568
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

flite won't work on this branch as #239194 wasn't backported

```
$ nix eval nixpkgs/release-23.05#flite.configureFlags
[ "--enable-shared" "--with-audio=alsa" ]
```

otherwise lgtm

Reviewed-by: getchoo <getchoo@users.noreply.github.com>
