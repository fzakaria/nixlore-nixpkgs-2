From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] msmtp: 1.8.14 -> 1.8.15
Date: Sun, 14 Mar 2021 14:51:55 +0000
Message-ID: <116313.r611704415@nixpkgs.nixlore.dev>
In-Reply-To: <116313@nixpkgs.nixlore.dev>
References: <116313@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116313#pullrequestreview-611704415
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

- [x] package built (see https://github.com/NixOS/nixpkgs/pull/116313#issuecomment-798920567)
- [ ] all depending packages build
- [x] tested on x86_64

```bash
...ew/pr-116313]$ ./results/msmtp/bin/msmtp --version
msmtp version 1.8.15
Platform: x86_64-pc-linux-gnu
[...]
...ew/pr-116313]$ ./results/msmtp/bin/msmtp

msmtp: no recipients found
```

Update looks good to me.

Reviewed-by: fabaff <fabaff@users.noreply.github.com>
