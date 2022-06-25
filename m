From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python310Packages.uvicorn: 0.17.6 -> 0.18.1
Date: Sat, 25 Jun 2022 10:13:36 +0000
Message-ID: <178699.c1166248259@nixpkgs.nixlore.dev>
In-Reply-To: <178699@nixpkgs.nixlore.dev>
References: <178699@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/178699#issuecomment-1166248259
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Could only make out one uvicorn related failure:

##### platformio

and by extension esphome

```
ERROR: Could not find a version that satisfies the requirement uvicorn==0.17.* (from platformio) (from versions: none)
ERROR: No matching distribution found for uvicorn==0.17.*
```

@superherointj It depends a bit on the kind of packages that get rebuilt. The number here is inflated by home-assistant tests, which are very cheap, check the succeeding builds.
