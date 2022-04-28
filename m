From: "duckpuppy" <duckpuppy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: topgrade fails to build on darwin x86_64
Date: Thu, 28 Apr 2022 20:13:32 +0000
Message-ID: <170640.c1112613547@nixpkgs.nixlore.dev>
In-Reply-To: <170640@nixpkgs.nixlore.dev>
References: <170640@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/170640#issuecomment-1112613547
X-GitHub-Login: duckpuppy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The only reason I think it's the SDK is that error sounds like the SDK doesn't have a class or method (the linker can't find that symbol) available to it.
