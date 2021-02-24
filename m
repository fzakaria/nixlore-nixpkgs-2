From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ssh-audit: 2.3.1 -> 2.4.0
Date: Wed, 24 Feb 2021 11:22:33 +0000
Message-ID: <114232.r597372235@nixpkgs.nixlore.dev>
In-Reply-To: <114232@nixpkgs.nixlore.dev>
References: <114232@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114232#pullrequestreview-597372235
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

- [x] package built (see https://github.com/NixOS/nixpkgs/pull/114232#issuecomment-785006587)
- [ ] all depending packages build
- [x] tested on x86_64

```bash
...ew/pr-114232]$ ./results/ssh-audit/bin/ssh-audit -h
# ssh-audit v2.4.0, https://github.com/jtesta/ssh-audit
[...]
...ew/pr-114232]$ ./results/ssh-audit/bin/ssh-audit localhost
# general
(gen) banner: SSH-2.0-OpenSSH_8.4
(gen) software: OpenSSH 8.4
(gen) compatibility: OpenSSH 7.4+, Dropbear SSH 2018.76+
(gen) compression: enabled (zlib@openssh.com)
[...]
```

Looks good to me.

Reviewed-by: fabaff <fabaff@users.noreply.github.com>
