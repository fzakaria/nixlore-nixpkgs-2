From: "TuxCoder" <TuxCoder@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] seahub - add ipv6 support
Date: Sat, 19 Mar 2022 09:31:09 +0000
Message-ID: <164713.c1072976702@nixpkgs.nixlore.dev>
In-Reply-To: <164713@nixpkgs.nixlore.dev>
References: <164713@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/164713#issuecomment-1072976702
X-GitHub-Login: TuxCoder
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hello @greigh,


> This is surprising since there is no seafile service, only seahub & seaf-server.

Ok thanks for pointing out, yeah this bad manuel changes for debuging, need to reinstall my test system,..
was such a small  patch, ... :)

>  Besides, seahub and seafile-server should be behind a reverse proxy (example configuration can be seen in nixos test), so only the reverse proxy have to deal with ipv6.

Yes I also use a reverse proxy with a Unix socket,
but I use for authentication Oauth2, this does a HTTPS request to a remote server, where I run into issues.
