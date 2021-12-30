From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] macchina: 5.0.5 -> 6.0.1
Date: Thu, 30 Dec 2021 20:24:40 +0000
Message-ID: <152748.r842077178@nixpkgs.nixlore.dev>
In-Reply-To: <152748@nixpkgs.nixlore.dev>
References: <152748@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/152748#pullrequestreview-842077178
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

- [x] package builds (see https://github.com/NixOS/nixpkgs/pull/152748#issuecomment-1003170231)
- [ ] all depending packages build
- [x] tested on x86_64

```bash
...ew/pr-152748]$ ./results/macchina/bin/macchina 
Error: Custom { kind: NotFound, error: "Could not locate the configuration file" }


                                                                                       
        a8888b.           Host        -  fab@nixos-tester003                         
       d888888b.          Machine     -  QEMU Standard PC (Q35 + ICH9, 2009) pc-q35-5.1
[...]
```

Change looks good to me.

Reviewed-by: fabaff <fabaff@users.noreply.github.com>
