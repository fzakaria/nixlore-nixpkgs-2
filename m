From: "pbsbot" <pbsbot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nanovna-qt: init at 20200403
Date: Tue, 11 Jun 2024 21:54:05 +0000
Message-ID: <253368.c2161663352@nixpkgs.nixlore.dev>
In-Reply-To: <253368@nixpkgs.nixlore.dev>
References: <253368@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/253368#issuecomment-2161663352
X-GitHub-Login: pbsbot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 253368` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package failed to build:

- nanovna-qt
```
firmwareupdater.H:23:30: error: 'uint32_t' has not been declared
   23 |     void beginUploadFirmware(uint32_t dstAddr,
```
and many more.
Likely it lacks a `#include <cstdlib>` somewhere, and some permissive compile flags
