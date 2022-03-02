From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] darwin.apple_sdk.frameworks.IOSurface: use Libsystem instead of xpc
Date: Wed, 02 Mar 2022 03:45:14 +0000
Message-ID: <161561.c1056135531@nixpkgs.nixlore.dev>
In-Reply-To: <161561@nixpkgs.nixlore.dev>
References: <161561@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161561#issuecomment-1056135531
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah, that's a known issue that our `Libsystem` is not compatible with our `libc++`. We might have to revert.
