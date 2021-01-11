From: "piegamesde" <piegamesde@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ajour: init at 0.6.3
Date: Mon, 11 Jan 2021 01:48:44 +0000
Message-ID: <108738.c757586263@nixpkgs.nixlore.dev>
In-Reply-To: <108738@nixpkgs.nixlore.dev>
References: <108738@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108738#issuecomment-757586263
X-GitHub-Login: piegamesde
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So, apparently exit code 101 is the panic exit code. So if this is not an abort, why am I not seeing a backtrace?

I don't know how `LD_DEBUG=libs` output looks like on a failure, but I can't see any obviously failing things there.
