From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] ath9k-htc-blobless-firmware: @SuperSandro2000's suggestions
Date: Fri, 13 Jan 2023 13:57:11 +0000
Message-ID: <210416.c1381894159@nixpkgs.nixlore.dev>
In-Reply-To: <210416@nixpkgs.nixlore.dev>
References: <210416@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/210416#issuecomment-1381894159
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Note that this PR also includes one additional tiny change: the unstable package changed from:

```
pname = "ath9k-htc-blobless-firmware";
version = "unstable-2022-05-22";
```

to

```
pname = "ath9k-htc-blobless-firmware-unstable";
version = "2022-05-22";
```

This made the logic slightly simpler.  If it is a problem I can switch back.
