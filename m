From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] yosys: add support for loading plugins, revert symbiflow changes
Date: Sat, 16 Jan 2021 00:23:12 +0000
Message-ID: <109461.c761271411@nixpkgs.nixlore.dev>
In-Reply-To: <109461@nixpkgs.nixlore.dev>
References: <109461@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109461#issuecomment-761271411
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Apology accepted. 

> And it's not like anyone is going to keel over if flex is in buildInputs instead of nativeBuildInputs.

If I remember correctly this is very important if you are cross compiling. If the inputs are not correct you might execute the binary in the architecture for the target instead of the host.

I think most of the formatting changes are coming from the revert which threw me very much of that you undid things intentionally.
