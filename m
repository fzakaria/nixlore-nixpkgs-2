From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linux: build with multipath tcp support
Date: Thu, 07 Jan 2021 11:38:41 +0000
Message-ID: <108627.c756064422@nixpkgs.nixlore.dev>
In-Reply-To: <108627@nixpkgs.nixlore.dev>
References: <108627@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108627#issuecomment-756064422
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> There are no downsides to enabling it afaict, since
applications need to opt-in when creating a socket.

I disagree, these are disabled by default for a reason, it increases the chance of a kernel crash simply because it's less tested and still in development. As far as I am concerned it should remained opt-in (at buildtime).

It could be made easier to enable via an lib.kernel.enableMptcp or something else. It's easy enough to enable locally but the  the kernel documentation is not up to date. I've been meaning to do this for a long time but I could review anyone's MR.
