From: "zhaofengli" <zhaofengli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/21] glibc: 2.35-224 -> 2.37-8
Date: Thu, 01 Sep 2022 06:27:43 +0000
Message-ID: <188492.c1233802991@nixpkgs.nixlore.dev>
In-Reply-To: <188492@nixpkgs.nixlore.dev>
References: <188492@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/188492#issuecomment-1233802991
X-GitHub-Login: zhaofengli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also we _might_ want to consider applying the patch to [re-enable `DT_DASH` in the glibc `.so`](https://github.com/archlinux/svntogit-packages/commit/e1d69d80d07494e3c086ee2c5458594d5261d2e4) like what Arch does. If we decide to do so, we should re-evaluate by the time 23.05 comes.

- https://github.com/ValveSoftware/Proton/issues/6051
- https://blog.hiler.eu/win32-the-only-stable-abi
