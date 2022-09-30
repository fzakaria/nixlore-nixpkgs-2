From: "sbourdeauducq" <sbourdeauducq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] [22.05] bind: 9.18.3 -> 9.18.7
Date: Fri, 30 Sep 2022 08:37:46 +0000
Message-ID: <192965.c1263282315@nixpkgs.nixlore.dev>
In-Reply-To: <192965@nixpkgs.nixlore.dev>
References: <192965@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/192965#issuecomment-1263282315
X-GitHub-Login: sbourdeauducq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Warning: If you have DNSSEC zones with `` dnssec-policy "default"``, applying this update may break your DNS server with:
```
named[1758363]: 'dnssec-policy;' requires dynamic DNS or inline-signing to be configured for the zone
named[1758363]: loading configuration: failure
named[1758363]: exiting (due to fatal error)
```
Not sure yet what the solution is.
