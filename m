From: "winpat" <winpat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] waypoint: 0.2.0 -> 0.2.1
Date: Sat, 06 Feb 2021 18:45:03 +0000
Message-ID: <112148.c774523052@nixpkgs.nixlore.dev>
In-Reply-To: <112148@nixpkgs.nixlore.dev>
References: <112148@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112148#issuecomment-774523052
X-GitHub-Login: winpat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Not sure why, but my local build fails with:

```
...
patching sources
configuring
building
vendor folder exists, please set 'vendorSha256 = null;' in your expression
builder for '/nix/store/yw81b341hz0hdxf9j8n9bhnjvmx1x9rl-waypoint-0.2.1-go-modules.drv' failed with exit code 10
...
```

Any idea why this did not happen in your case @06kellyjac ?
