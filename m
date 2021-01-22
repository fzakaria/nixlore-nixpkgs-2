From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Support for F2FS compression in kernel is missing
Date: Fri, 22 Jan 2021 21:43:54 +0000
Message-ID: <110534.c765701889@nixpkgs.nixlore.dev>
In-Reply-To: <110534@nixpkgs.nixlore.dev>
References: <110534@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/110534#issuecomment-765701889
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Not -zen specific, we don't enable it in any Linux build for some reason. Makes me wonder what other cool features we're missing because we're simply not enabling them.

The compressor-specific options are on by default, so we should only need to enable `F2FS_FS_COMPRESSION`:

https://github.com/NixOS/nixpkgs/pull/110542
