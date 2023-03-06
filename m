From: "Kupac" <Kupac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] r-modules: Replace MRAN with Posit
Date: Mon, 06 Mar 2023 13:16:23 +0000
Message-ID: <219275.c1456117394@nixpkgs.nixlore.dev>
In-Reply-To: <219275@nixpkgs.nixlore.dev>
References: <219275@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/219275#issuecomment-1456117394
X-GitHub-Login: Kupac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```R
# needs jsonlite
dates <- jsonlite::stream_in(url("https://packagemanager.rstudio.com/__api__/repos/2/transaction-dates"))
snapshotDate <- as.Date(dates[nrow(dates), "alias"])
```
