From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.hydrus: 431 -> 434
Date: Sat, 10 Apr 2021 14:28:17 +0000
Message-ID: <119032.r632925354@nixpkgs.nixlore.dev>
In-Reply-To: <119032@nixpkgs.nixlore.dev>
References: <119032@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119032#pullrequestreview-632925354
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

- [x] package built (see https://github.com/NixOS/nixpkgs/pull/119032#issuecomment-817144803)
- [ ] all depending packages build
- [x] tested on x86_64

```bash
...ew/pr-119032]$ ./results/hydrus/bin/hydrus-server 
2021/04/10 16:27:45: Initialising controller…
2021/04/10 16:27:45: Initialising db…
2021/04/10 16:27:46: Initialising daemons…
2021/04/10 16:27:46: Starting services…
2021/04/10 16:27:46: Generating new cert/key files.
2021/04/10 16:27:46: Running "server admin" on port 45870.
2021/04/10 16:27:46: Services started
2021/04/10 16:27:46: Server is running. Press Ctrl+C to quit.
[...]
```

Change looks good to me.

Reviewed-by: fabaff <fabaff@users.noreply.github.com>
