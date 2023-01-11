From: "pacien" <pacien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/qemu-vm: add option "restrictNetwork"
Date: Wed, 11 Jan 2023 19:52:46 +0000
Message-ID: <200225.c1379404430@nixpkgs.nixlore.dev>
In-Reply-To: <200225@nixpkgs.nixlore.dev>
References: <200225@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/200225#issuecomment-1379404430
X-GitHub-Login: pacien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Quoting Robert Hensing (2023-01-11 01:11:36)
> Perhaps you could run a web server on the host at some non-privileged port?
> Perhaps python's
> [`http.server`](https://docs.python.org/3/library/http.server.html)?

I cannot find a suitable option in the testing module to run things on the
host (within the sandbox) without bypassing the test-driver.
What would be the correct way to run this on the host?

How would one also get an internally routable IP address within the sandbox,
without involving any of qemu's virtual networking, which would not be affected
by the option?
