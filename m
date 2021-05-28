From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] logrotate: 3.18.0 -> 3.18.1
Date: Fri, 28 May 2021 10:28:15 +0000
Message-ID: <124091.r671159626@nixpkgs.nixlore.dev>
In-Reply-To: <124091@nixpkgs.nixlore.dev>
References: <124091@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124091#pullrequestreview-671159626
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

- [x] package built (see https://github.com/NixOS/nixpkgs/pull/124091#issuecomment-850319370)
- [ ] all depending packages build
- [x] tested on x86_64

```bash
...ew/pr-124091]$ ./results/logrotate/bin/logrotate --version
logrotate source

    Default mail command:       /nix/store/qwbfdwrk7n6lc5bd2r22dxdixr4zw0da-mailutils-3.12/bin/mail
    Default compress command:   /nix/store/9hxb506q8285gckhdacr72qx3zlkxrl6-gzip-1.10/bin/gzip
    Default uncompress command: /nix/store/9hxb506q8285gckhdacr72qx3zlkxrl6-gzip-1.10/bin/gunzip
    Default compress extension: .gz
    Default state file path:    /var/lib/logrotate.status
    ACL support:                yes
    SELinux support:            no
```

Change looks good to me.

Reviewed-by: fabaff <fabaff@users.noreply.github.com>
