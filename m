From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] compsize: 1.4 -> 1.5
Date: Wed, 10 Feb 2021 02:52:27 +0000
Message-ID: <112605.r587210413@nixpkgs.nixlore.dev>
In-Reply-To: <112605@nixpkgs.nixlore.dev>
References: <112605@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112605#pullrequestreview-587210413
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

```
❯ sudo ./result/bin/compsize /home
[sudo] password for hexa: 
Processed 3181195 files, 2109918 regular extents (2110783 refs), 1728399 inline.
Type       Perc     Disk Usage   Uncompressed Referenced  
TOTAL       84%      306G         362G         362G       
none       100%      269G         269G         269G       
zstd        40%       37G          93G          93G  
```

Reviewed-by: mweinelt <mweinelt@users.noreply.github.com>
