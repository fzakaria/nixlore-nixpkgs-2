From: "toonn" <toonn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Have IOSurface depend on Libsystem rather than XPC
Date: Fri, 22 Apr 2022 21:08:47 +0000
Message-ID: <163052.c1106865286@nixpkgs.nixlore.dev>
In-Reply-To: <163052@nixpkgs.nixlore.dev>
References: <163052@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/163052#issuecomment-1106865286
X-GitHub-Login: toonn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Good digging. I'm not sure where the include order is determined. Would changing this order be a fix or would other programs expect libSystem's `math.h`?
