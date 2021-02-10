From: "matthiasbeyer" <matthiasbeyer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [20.09] nextcloud does not start
Date: Wed, 10 Feb 2021 11:38:07 +0000
Message-ID: <112640.c776648517@nixpkgs.nixlore.dev>
In-Reply-To: <112640@nixpkgs.nixlore.dev>
References: <112640@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/112640#issuecomment-776648517
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

from the `/etc/passwd`:

```
bob:x:1001:100::/home/bob:/var/run/current-system/sw/bin/bash
nextcloud:x:1001:994::/var/lib/nextcloud:/run/current-system/sw/bin/nologin
```

I don't know why this didn't fail during deployment.
