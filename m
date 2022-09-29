From: "hmenke" <hmenke@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] shadowsocks-v2ray-plugin: 1.3.1 -> 1.3.2
Date: Thu, 29 Sep 2022 07:17:22 +0000
Message-ID: <193466.c1261866835@nixpkgs.nixlore.dev>
In-Reply-To: <193466@nixpkgs.nixlore.dev>
References: <193466@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/193466#issuecomment-1261866835
X-GitHub-Login: hmenke
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Execution fails with
```
panic: qtls.CertificateRequestInfo doesn't match

goroutine 1 [running]:
github.com/marten-seemann/qtls-go1-16.init.0()
	github.com/marten-seemann/qtls-go1-16@v0.1.3/unsafe.go:17 +0x198
```
I have to check why.
