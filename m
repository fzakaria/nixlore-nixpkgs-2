From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sslscan: 2.0.10 -> 2.0.11
Date: Thu, 23 Dec 2021 07:09:38 +0000
Message-ID: <151749.r839066870@nixpkgs.nixlore.dev>
In-Reply-To: <151749@nixpkgs.nixlore.dev>
References: <151749@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/151749#pullrequestreview-839066870
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

- [x] package builds (see https://github.com/NixOS/nixpkgs/pull/151749#issuecomment-1000090920)
- [ ] all depending packages build
- [x] tested on x86_64

```bash
...ew/pr-151749]$ ./results/sslscan/bin/sslscan nixos.org
Version: 2.0.11
OpenSSL 1.1.1l  24 Aug 2021

Connected to 206.189.50.215

Testing SSL server nixos.org on port 443 using SNI name nixos.org

  SSL/TLS Protocols:
SSLv2     disabled
SSLv3     disabled
TLSv1.0   disabled
TLSv1.1   disabled
TLSv1.2   enabled
TLSv1.3   enabled
[...]
```

Change looks good to me.

Reviewed-by: fabaff <fabaff@users.noreply.github.com>
