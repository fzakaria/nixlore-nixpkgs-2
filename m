From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nikto: init at 2.2.0
Date: Sat, 30 Jan 2021 16:44:00 +0000
Message-ID: <111299.c770241773@nixpkgs.nixlore.dev>
In-Reply-To: <111299@nixpkgs.nixlore.dev>
References: <111299@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/111299#issuecomment-770241773
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Package seems to work.

```bash
...ew/pr-111299]$ ./results/nikto/bin/nikto -host 192.168.1.1
- Nikto v2.2.0
---------------------------------------------------------------------------
+ Target IP:          192.168.1.1
+ Target Hostname:    192.168.1.1
+ Target Port:        80
+ Start Time:         2021-01-30 17:40:00 (GMT1)
---------------------------------------------------------------------------
+ Server: lighttpd/1.4.39
+ Allowed HTTP Methods: OPTIONS, GET, HEAD, POST .
+ 8201 requests: 0 error(s) and 3 item(s) reported on remote host
+ End Time:           2021-01-30 17:41:41 (GMT1) (101 seconds)
---------------------------------------------------------------------------
+ 1 host(s) tested
```
