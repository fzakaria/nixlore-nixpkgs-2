From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] apple_sdk_11_0: make available for use on x86_64-darwin
Date: Fri, 24 Jun 2022 07:56:13 +0000
Message-ID: <176661.c1165307994@nixpkgs.nixlore.dev>
In-Reply-To: <176661@nixpkgs.nixlore.dev>
References: <176661@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/176661#issuecomment-1165307994
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Some Go builds started failing at runtime, due to missing symbols:

https://github.com/NixOS/nixpkgs/pull/178534/files#diff-433679f97808e47e02611c3e6385303e1abbe35f206e8a638640da4165c7cbbeR39

If this gets in, would we use that SDK for building go binaries on aarch64-darwin?
