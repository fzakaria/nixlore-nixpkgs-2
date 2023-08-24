From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: golangci-lint built with go1.21
Date: Thu, 24 Aug 2023 20:53:56 +0000
Message-ID: <251099.c1692392876@nixpkgs.nixlore.dev>
In-Reply-To: <251099@nixpkgs.nixlore.dev>
References: <251099@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/251099#issuecomment-1692392876
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ptman currently default go in `nixpkgs` is go1.20. you can rebuild golangci-lint with go1.21 using 

`
golangci-lint.override { buildGoModule = buildGo121Module; }
`
