From: "tobim" <tobim@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Can't build with alternate compilers (Clang) on Ubuntu 18.04
Date: Fri, 26 Jun 2020 08:50:10 +0000
Message-ID: <91561.c650066528@nixpkgs.nixlore.dev>
In-Reply-To: <91561@nixpkgs.nixlore.dev>
References: <91561@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/91561#issuecomment-650066528
X-GitHub-Login: tobim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It looks like `/usr/include/x86_64-linux-gnu/` ended up in your include paths. Can you pass the `-v` option to your compile command to inspect what the final environment is made up of?
