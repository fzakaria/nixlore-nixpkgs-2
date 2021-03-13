From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] upterm: 0.5.2 -> 0.6.5
Date: Sat, 13 Mar 2021 21:17:10 +0000
Message-ID: <116226.r611638444@nixpkgs.nixlore.dev>
In-Reply-To: <116226@nixpkgs.nixlore.dev>
References: <116226@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116226#pullrequestreview-611638444
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

- [x] package built (see https://github.com/NixOS/nixpkgs/pull/116226#issuecomment-798786762)
- [ ] all depending packages build
- [x] tested on x86_64
```bash
...ew/pr-116226]$ ./results/upterm/bin/upterm version
Upterm version v0.6.5
...ew/pr-116226]$ ./results/upterm/bin/upterm host -- bash
The authenticity of host 'uptermd.upterm.dev (157.230.199.75)' can't be established.
ED25519 key fingerprint is SHA256:9ajV8J....E.
Are you sure you want to continue connecting (yes/no/[fingerprint])? yes
=== WB8NAI0EC5FT2N6A0OER                                                                 
Command:                bash                                                            
Force Command:          n/a                                                             
Host:                   ssh://uptermd.upterm.dev:22                                     
SSH Session:            ssh WB8....OjIy@uptermd.upterm.dev
Press <q> or <ctrl-c> to continue...
```
Update looks good to me.

Reviewed-by: fabaff <fabaff@users.noreply.github.com>
