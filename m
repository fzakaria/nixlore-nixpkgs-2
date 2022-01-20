From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] amass: 3.15.2 -> 3.16.0
Date: Thu, 20 Jan 2022 13:28:32 +0000
Message-ID: <155668.c1017504867@nixpkgs.nixlore.dev>
In-Reply-To: <155668@nixpkgs.nixlore.dev>
References: <155668@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/155668#issuecomment-1017504867
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> If I run amass enum -list I have no data sources.

Works for me.

```bash
...ew/pr-155668-1]$ ./results/amass/bin/amass enum -list
Data Source               | Type                    | Available
--------------------------------------------------------------------------------
360PassiveDNS               api                         
ARIN                        api                         *
AbuseIPDB                   scrape                      *
Ahrefs                      api                         
AlienVault                  api                         *
[...]
```


```bash
$ nix-shell -p amass
this path will be fetched (13.29 MiB download, 32.68 MiB unpacked):
  /nix/store/2vy84ggp1m8kws89xxa6k7pkxzpmbqhy-amass-3.15.2
copying path '/nix/store/2vy84ggp1m8kws89xxa6k7pkxzpmbqhy-amass-3.15.2' from 'https://cache.nixos.org'...

[nix-shell:~/nixpkgs]$ amass enum -list
Data Source               | Type                    | Available
--------------------------------------------------------------------------------
360PassiveDNS               api                         
ARIN                        api                         *
AbuseIPDB                   scrape                      *
Ahrefs                      api                         
[...]
```
