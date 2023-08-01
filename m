From: "dje4321" <dje4321@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/kernel: Added optional support for consoleLogLevel
Date: Tue, 01 Aug 2023 00:31:01 +0000
Message-ID: <246342.c1659388478@nixpkgs.nixlore.dev>
In-Reply-To: <246342@nixpkgs.nixlore.dev>
References: <246342@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/246342#issuecomment-1659388478
X-GitHub-Login: dje4321
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Personally I am going to stick with `lib.optionals` simply for the reason that the list return type is explicit within the code and makes it clearer to new people like me what the code is supposed todo.
