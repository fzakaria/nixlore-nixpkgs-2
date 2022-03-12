From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] checkSSLCert: 2.21.0 -> 2.22.0
Date: Sat, 12 Mar 2022 09:37:01 +0000
Message-ID: <163741.r907978751@nixpkgs.nixlore.dev>
In-Reply-To: <163741@nixpkgs.nixlore.dev>
References: <163741@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/163741#pullrequestreview-907978751
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

- [x] package builds (see https://github.com/NixOS/nixpkgs/pull/163741#issuecomment-1065851128)
- [ ] all depending packages build
- [x] tested on x86_64

```bash
...ew/pr-163741]$ ./results/checkSSLCert/bin/check_ssl_cert 
Error: No host specified

Usage: check_ssl_cert -H host [OPTIONS]
       check_ssl_cert -f file [OPTIONS]
[...]
```

Change looks good to me.

Reviewed-by: fabaff <fabaff@users.noreply.github.com>
