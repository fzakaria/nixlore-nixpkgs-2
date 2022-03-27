From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] seatd: honor systemdSupport attr
Date: Sun, 27 Mar 2022 10:44:43 +0000
Message-ID: <160967.c1079903008@nixpkgs.nixlore.dev>
In-Reply-To: <160967@nixpkgs.nixlore.dev>
References: <160967@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/160967#issuecomment-1079903008
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@a-m-joseph feel free to give me a ping if you need a merge or some PR is stuck. I can usually help out.

Currently ofborg fails to build the package because 

```
builder for '/nix/store/m4nrv2ahirhfmxfw9990kv7nw3kswv0d-seatd-0.6.4.drv' failed to produce output path '/nix/store/xdzhdpcnmkrcs33g867s9njvpjb1n3hq-seatd-0.6.4-bin'
```

I think we need to make the bin output depended on systemd but I think this is a bug because ``result-bin/bin/seatd`` and ``result-bin/bin/seatd-launch`` are not build.
