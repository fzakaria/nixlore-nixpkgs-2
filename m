From: "chaoky" <chaoky@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] activitywatch: init at 0.12.1
Date: Fri, 07 Apr 2023 16:09:23 +0000
Message-ID: <214085.c1500424275@nixpkgs.nixlore.dev>
In-Reply-To: <214085@nixpkgs.nixlore.dev>
References: <214085@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/214085#issuecomment-1500424275
X-GitHub-Login: chaoky
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I see these on the runtime logs
```bash
/nix/store/8jlrffqj4h476lmd42l3flrpcl6z2813-ActivityWatch-0.12.1/opt/activitywatch/libstdc++.so.6: version `GLIBCXX_3.4.29' not found (required by /nix/store/3ph4rh9id7an858r1p7dj90nhf78g7s0-libproxy-0.4.18/lib/libproxy.so.1)
```
I'm not sure weather this is a non-nixos issue, or how to fix it, if it isn't it. 
This comes from glib-networking, which is not essential for this package.
