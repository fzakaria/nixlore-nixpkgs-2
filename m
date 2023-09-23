From: "LeSuisse" <LeSuisse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libarchive: 3.6.2 -> 3.7.2
Date: Sat, 23 Sep 2023 16:25:06 +0000
Message-ID: <244713.c1732358170@nixpkgs.nixlore.dev>
In-Reply-To: <244713@nixpkgs.nixlore.dev>
References: <244713@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/244713#issuecomment-1732358170
X-GitHub-Login: LeSuisse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Rebased on top of staging and updated to 3.7.2 (sorry for the noise, I first rebased it on top of master by mistake).

Flagging this as security related even if CVE-2023-30571 is not fixed.
3.7.1 and 3.7.2 contains security fixes (no CVE ID seems to be associated with them?):
https://github.com/libarchive/libarchive/commit/ee312cfd05c1d1d38f3a5dd10872b97cbc11902c
https://github.com/libarchive/libarchive/commit/1b4e0d0f9d445ba3e4d0c7db7ce0b30300572fe8
