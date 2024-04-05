From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Redis server hangs on activation
Date: Fri, 05 Apr 2024 17:21:54 +0000
Message-ID: <222005.c2040295378@nixpkgs.nixlore.dev>
In-Reply-To: <222005@nixpkgs.nixlore.dev>
References: <222005@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/222005#issuecomment-2040295378
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Is maybe your redis database to big and takes longer than the 30s to load which are configured in TimeoutStartSec?

See
```
Supervised by systemd. Please make sure you set appropriate values for TimeoutStartSec and TimeoutStopSec in your service unit.
```

I think this is issue is specific to your config, since we test this specifically in the nixos test and there it doesn' fail.
