From: "zowoq" <zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] go_1_17: init at 1.17.1
Date: Mon, 21 Jun 2021 10:34:30 +0000
Message-ID: <127519.c864926149@nixpkgs.nixlore.dev>
In-Reply-To: <127519@nixpkgs.nixlore.dev>
References: <127519@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/127519#issuecomment-864926149
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah, this release isn't going to be easy ...

> Go 1.17 requires macOS 10.13 High Sierra or later

`aarch64-darwin` is `11.0.0` but `x86_64-darwin` is `10.12`.

> If the main module specifies go 1.17 or higher

Updating to 1.17 and pinning `darwin` or even just `x86_64-darwin` to 1.16 seems like it's going to end up causing problems.
