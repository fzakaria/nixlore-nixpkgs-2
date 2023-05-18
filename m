From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] mlterm: Add support for many build configuration variables
Date: Thu, 18 May 2023 08:22:40 +0000
Message-ID: <226218.c1552713431@nixpkgs.nixlore.dev>
In-Reply-To: <226218@nixpkgs.nixlore.dev>
References: <226218@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/226218#issuecomment-1552713431
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I will note here that something went wrong with the compilation of the `libexec/mlterm/mlconfig` tool - no matter what is the value of `--with-tools` it doesn't get compiled... Seems like an upstream issue to me. Will have a look at it later.
