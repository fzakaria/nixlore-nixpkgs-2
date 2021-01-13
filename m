From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] go-shadowsocks2: 0.0.11 -> 0.1.3
Date: Wed, 13 Jan 2021 10:31:53 +0000
Message-ID: <109258.r567087783@nixpkgs.nixlore.dev>
In-Reply-To: <109258@nixpkgs.nixlore.dev>
References: <109258@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109258#pullrequestreview-567087783
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

- [x] package build (see https://github.com/NixOS/nixpkgs/pull/109258#issuecomment-759356383)
- [ ] all depending packages build
- [x] executables tested on x86_64

```bash
..shadowsocks2/bin]$ ./go-shadowsocks2 
Usage of ./go-shadowsocks2:
  -c string
    	client connect address or url
  -cipher string
    	available ciphers: AEAD_AES_128_GCM AEAD_AES_256_GCM AEAD_CHACHA20_POLY1305 (default "AEAD_CHACHA20_POLY1305")
[...]
```

Looks good to me.

Reviewed-by: fabaff <fabaff@users.noreply.github.com>
