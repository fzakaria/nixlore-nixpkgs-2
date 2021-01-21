From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bettercap: 2.28 -> 2.29
Date: Thu, 21 Jan 2021 14:53:04 +0000
Message-ID: <110327.r573408562@nixpkgs.nixlore.dev>
In-Reply-To: <110327@nixpkgs.nixlore.dev>
References: <110327@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110327#pullrequestreview-573408562
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

- [x] package build (see https://github.com/NixOS/nixpkgs/pull/110327#issuecomment-764689381)
- [ ] all depending packages build
- [x] executables tested on x86_64

```bash
...ew/pr-110327]$ sudo ./results/bettercap/bin/bettercap 
bettercap v2.29 (built for linux amd64 with go1.15.7) [type 'help' for a list of commands]

192.168.1.0/24 > 192.168.1.123  » help

           help MODULE : List available commands or show module specific help if no module name is provided.
[...]
```

Looks good to me.

Reviewed-by: fabaff <fabaff@users.noreply.github.com>
