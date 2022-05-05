From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] authenticator: 4.0.3 -> 4.1.1
Date: Thu, 05 May 2022 23:38:37 +0000
Message-ID: <170377.c1119140951@nixpkgs.nixlore.dev>
In-Reply-To: <170377@nixpkgs.nixlore.dev>
References: <170377@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170377#issuecomment-1119140951
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It looks like the build system is meson.
I'm not very familiar with this build system.
it looks like the dependency you are having a problem with is getting compiled with gcc and not clang.
Not sure what environment variable to set to switch it to clang.
