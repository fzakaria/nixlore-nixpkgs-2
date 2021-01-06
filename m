From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.zigpy: 0.26.0 -> 0.28.2, python3Packages.aiosqlite: 0.12.0 -> 0.16.0, python3Packages.zha-quirks: 0.0.47 -> 0.0.48, fix tests
Date: Wed, 06 Jan 2021 20:43:47 +0000
Message-ID: <106778.c755665217@nixpkgs.nixlore.dev>
In-Reply-To: <106778@nixpkgs.nixlore.dev>
References: <106778@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/106778#issuecomment-755665217
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm sorry I missed this, it was WIP when I first looked at it and I didn't notice when it was finished. By now the most recent version of home-assistant depends on even newer versions, e.g.:

```
homeassistant/components/zha/manifest.json
13:    "zigpy==0.29.0",
homeassistant/components/zha/manifest.json
10:    "zha-quirks==0.0.51",
```

Superseded by #108602 .
