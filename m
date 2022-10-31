From: "jsoo1" <jsoo1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/24] arangodb: 3.4.8 -> 3.10.0
Date: Mon, 31 Oct 2022 16:57:36 +0000
Message-ID: <194670.c1297388674@nixpkgs.nixlore.dev>
In-Reply-To: <194670@nixpkgs.nixlore.dev>
References: <194670@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194670#issuecomment-1297388674
X-GitHub-Login: jsoo1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I decided to keep only `x86_64-linux` as the supported system for `arangodb` since I can't find a reasonable default value for `-DTARGET_ARCHITECTURE` on `aarch64-linux`.  I documented the change and how to alter the new parameters.

Also, I used `haswell` as the default architecture since `generic` and `none` both fail to build and I don't really have the time to understand why. I documented this change and how to alter that behavior as well.
