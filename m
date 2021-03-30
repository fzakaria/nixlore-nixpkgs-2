From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] clightd: 5.2 -> 5.3
Date: Tue, 30 Mar 2021 15:55:03 +0000
Message-ID: <118038.r624435465@nixpkgs.nixlore.dev>
In-Reply-To: <118038@nixpkgs.nixlore.dev>
References: <118038@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118038#pullrequestreview-624435465
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

- [x] package built (see https://github.com/NixOS/nixpkgs/pull/118038#issuecomment-810358650)
- [ ] all depending packages build
- [x] tested on x86_64

```bash
...ew/pr-118038]$ sudo ./results/clightd/bin/clightd -h
Registered 'Als' sensor plugin.
[...]
Registered 'Xorg' screen plugin.
Failed to acquire service name: Permission denied
```

Change looks good to me. No display attached to the system to actually testing the daemon.

Reviewed-by: fabaff <fabaff@users.noreply.github.com>
