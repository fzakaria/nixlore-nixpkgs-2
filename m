From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] masscan: 1.3.0 -> 1.3.1
Date: Wed, 27 Jan 2021 07:41:59 +0000
Message-ID: <110894.r577054943@nixpkgs.nixlore.dev>
In-Reply-To: <110894@nixpkgs.nixlore.dev>
References: <110894@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110894#pullrequestreview-577054943
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Looks like this release is mostly bugfixes. I tested masscan with
```
# result/bin/masscan -p 80 0.0.0.0/0 --excludefile result/etc/masscan/exclude.conf
```
and seems to work all right.

Reviewed-by: rnhmjoj <rnhmjoj@users.noreply.github.com>
