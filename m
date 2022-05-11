From: "lheckemann" <lheckemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] Linux kernels 2022-05-11
Date: Wed, 11 May 2022 11:49:08 +0000
Message-ID: <172469.c1123641540@nixpkgs.nixlore.dev>
In-Reply-To: <172469@nixpkgs.nixlore.dev>
References: <172469@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172469#issuecomment-1123641540
X-GitHub-Login: lheckemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes CVE-2022-1652 (linux commit d91ca05d52fabf68c0376bcfeed1a52be68a8e1b) for 5.17. Confirmed that in the config file:
```
# CONFIG_BLK_DEV_FD_RAWCMD is not set
```
