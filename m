From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: 20.09 Feature freeze items
Date: Sat, 15 Aug 2020 20:02:05 +0000
Message-ID: <95475.c674441702@nixpkgs.nixlore.dev>
In-Reply-To: <95475@nixpkgs.nixlore.dev>
References: <95475@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/95475#issuecomment-674441702
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@aanderse It tries to compile a small program against `libxml2`, but fails to do so; although the `PKG_CONFIG_PATH` appears to contain libxml2.

It can be fixed short term by removing `libxml2`, but I'm not sure if that's acceptable for the server
