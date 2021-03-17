From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] [20.09] python3Packages.aiohttp: 3.6.2 -> 3.6.3; patch CVE-2021-21330
Date: Wed, 17 Mar 2021 05:14:14 +0000
Message-ID: <116568.r613927234@nixpkgs.nixlore.dev>
In-Reply-To: <116568@nixpkgs.nixlore.dev>
References: <116568@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116568#pullrequestreview-613927234
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

do you mind touching up `gns3-server`?
```
  ERROR: Could not find a version that satisfies the requirement aiohttp==3.6.2 (from gns3-server==2.2.13) (from versions: none)
  ERROR: No matching distribution found for aiohttp==3.6.2 (from gns3-server==2.2.13)
```

should just be able to do a `substituteInPlace`
