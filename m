From: "lassulus" <lassulus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] bee: init at 0.1.0
Date: Sat, 22 Aug 2020 10:17:22 +0000
Message-ID: <91825.c678622882@nixpkgs.nixlore.dev>
In-Reply-To: <91825@nixpkgs.nixlore.dev>
References: <91825@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91825#issuecomment-678622882
X-GitHub-Login: lassulus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

getting this error:
```
panic: qtls.ConnectionState not compatible with tls.ConnectionState

goroutine 1 [running]:
github.com/lucas-clemente/quic-go/internal/handshake.init.1()
	/build/source/vendor/github.com/lucas-clemente/quic-go/internal/handshake/unsafe.go:17 +0x12e
```
