From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lxd: Add VMs support
Date: Thu, 01 Dec 2022 14:49:56 +0000
Message-ID: <166858.c1333880286@nixpkgs.nixlore.dev>
In-Reply-To: <166858@nixpkgs.nixlore.dev>
References: <166858@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/166858#issuecomment-1333880286
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I've been unable to get this PR working with lxd 5.8:
> 
> ```
> ─❯ lxc launch images:alpine/3.17 t1 --vm -c security.secureboot=false
> Error: Failed parsing vsock address: input does not match format
> ```

I was able to reproduce using the Ubuntu snap, so I'll report it upstream.

I was /not/ able to reproduce the 5.7 issue in the Ubuntu snap. It starts VMs without issue.
