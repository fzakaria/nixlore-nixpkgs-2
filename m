From: "clerie" <clerie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gobuster: 3.3.0 -> 3.4.0
Date: Tue, 20 Dec 2022 15:28:10 +0000
Message-ID: <206981.r1224685995@nixpkgs.nixlore.dev>
In-Reply-To: <206981@nixpkgs.nixlore.dev>
References: <206981@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/206981#pullrequestreview-1224685995
X-GitHub-Login: clerie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Tested binary and seems to work.

```
[clerie@osmium:~/.cache/nixpkgs-review/pr-206981]$ gobuster dns -w rockyou.txt -d clerie.de
===============================================================
Gobuster v3.4
by OJ Reeves (@TheColonial) & Christian Mehlmauer (@firefart)
===============================================================
[+] Domain:     clerie.de
[+] Threads:    10
[+] Timeout:    1s
[+] Wordlist:   rockyou.txt
===============================================================
2022/12/20 16:23:24 Starting gobuster in DNS enumeration mode
===============================================================
Progress: 8378 / 14344393 (0.06%)^C
[!] Keyboard interrupt detected, terminating.

===============================================================
2022/12/20 16:26:53 Finished
===============================================================
```

Reviewed-by: clerie <clerie@users.noreply.github.com>
