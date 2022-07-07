From: "ajs124" <ajs124@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] krb5: 1.19.3 -> 1.20
Date: Thu, 07 Jul 2022 18:03:40 +0000
Message-ID: <180531.c1178015192@nixpkgs.nixlore.dev>
In-Reply-To: <180531@nixpkgs.nixlore.dev>
References: <180531@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/180531#issuecomment-1178015192
X-GitHub-Login: ajs124
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hm, probably, yes. Although just building `krb5` tests both the `libkrb5` and `krb5` build, because `curl` depends on `libkrb5`.
