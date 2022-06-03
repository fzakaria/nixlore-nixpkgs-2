From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_wpscan:_3.8.20_=E2=86=92_3.8.22?=
Date: Fri, 03 Jun 2022 14:07:15 +0000
Message-ID: <176101.r994964424@nixpkgs.nixlore.dev>
In-Reply-To: <176101@nixpkgs.nixlore.dev>
References: <176101@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/176101#pullrequestreview-994964424
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

- [x] package builds (see https://github.com/NixOS/nixpkgs/pull/176101#issuecomment-1145995378)
- [ ] all depending packages build
- [x] tested on x86_64

```bash
...kgs-review/pr-176101-1]$ ./results/wpscan/bin/wpscan --url https://www.eastermundigen.ch
_______________________________________________________________
         __          _______   _____
         \ \        / /  __ \ / ____|
          \ \  /\  / /| |__) | (___   ___  __ _ _ __ ®
           \ \/  \/ / |  ___/ \___ \ / __|/ _` | '_ \
            \  /\  /  | |     ____) | (__| (_| | | | |
             \/  \/   |_|    |_____/ \___|\__,_|_| |_|

         WordPress Security Scanner by the WPScan Team
                         Version 3.8.22
       Sponsored by Automattic - https://automattic.com/
       @_WPScan_, @ethicalhack3r, @erwan_lr, @firefart
_______________________________________________________________

[+] URL: https://www.eastermundigen.ch/ [217.26.61.190]
[+] Started: Fri Jun  3 16:05:08 2022

Interesting Finding(s):

[+] Headers
 | Interesting Entry: server: Apache
[...]
[+] Finished: Fri Jun  3 16:05:22 2022
[+] Requests Done: 178
[+] Cached Requests: 7
[+] Data Sent: 47.423 KB
[+] Data Received: 445.745 KB
[+] Memory used: 270.086 MB
[+] Elapsed time: 00:00:13

```

Change looks good to me.

Reviewed-by: fabaff <fabaff@users.noreply.github.com>
