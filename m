From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] librespeed-cli: 1.0.8 -> 1.0.9
Date: Wed, 12 May 2021 06:54:10 +0000
Message-ID: <122683.r657521263@nixpkgs.nixlore.dev>
In-Reply-To: <122683@nixpkgs.nixlore.dev>
References: <122683@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122683#pullrequestreview-657521263
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

- [x] package built (see https://github.com/NixOS/nixpkgs/pull/122683#issuecomment-839513219)
- [ ] all depending packages build
- [x] tested on x86_64

```bash
...ew/pr-122683]$ ./results/librespeed-cli/bin/librespeed-cli 
Retrieving server list from https://librespeed.org/backend-servers/servers.php
Selecting the fastest server based on ping
Selected server: Nuremberg, Germany (3) (Hetzner) [de3.backend.librespeed.org]
Sponsored by: LibreSpeed @ https://librespeed.org
You're testing from: 80.219.53.185 - Liberty Global B.V., CH (560 km)
Ping: 21 ms     Jitter: 1 ms
Downloading...  ⡿  616.81 Mbps ^C
[...]           
```

Change looks good to me.

Reviewed-by: fabaff <fabaff@users.noreply.github.com>
