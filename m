From: "c0bw3b" <c0bw3b@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nghttp2: 1.43.0 -> 1.47.0
Date: Thu, 10 Mar 2022 08:20:06 +0000
Message-ID: <162093.c1063787744@nixpkgs.nixlore.dev>
In-Reply-To: <162093@nixpkgs.nixlore.dev>
References: <162093@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/162093#issuecomment-1063787744
X-GitHub-Login: c0bw3b
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 162093` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  3 packages built:

- curl
- libsoup
- nghttp2

---
```session
$ ./results/curl/bin/curl -V
curl 7.81.0 (x86_64-pc-linux-gnu) libcurl/7.81.0 OpenSSL/1.1.1m zlib/1.2.11 brotli/1.0.9 zstd/1.5.2 libidn2/2.3.2 libssh2/1.10.0 nghttp2/1.47.0
Release-Date: 2022-01-05
Protocols: dict file ftp ftps gopher gophers http https imap imaps mqtt pop3 pop3s rtsp scp sftp smb smbs smtp smtps telnet tftp 
Features: alt-svc AsynchDNS brotli GSS-API HSTS HTTP2 HTTPS-proxy IDN IPv6 Kerberos Largefile libz NTLM NTLM_WB SPNEGO SSL TLS-SRP UnixSockets zstd

$ ./results/curl/bin/curl -I https://nghttp2.org
HTTP/2 200 
date: Thu, 10 Mar 2022 08:15:02 GMT
content-type: text/html
last-modified: Wed, 23 Feb 2022 08:29:50 GMT
etag: "6215f07e-19d8"
accept-ranges: bytes
content-length: 6616
x-backend-header-rtt: 0.002579
strict-transport-security: max-age=31536000
server: nghttpx
alt-svc: h3=":443"; ma=3600, h3-29=":443"; ma=3600
via: 2 nghttpx
x-frame-options: SAMEORIGIN
x-xss-protection: 1; mode=block
x-content-type-options: nosniff
```
---

@ofborg eval
