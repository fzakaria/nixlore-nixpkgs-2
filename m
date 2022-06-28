From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] botan2: refactor
Date: Tue, 28 Jun 2022 20:41:55 +0000
Message-ID: <179301.c1169214944@nixpkgs.nixlore.dev>
In-Reply-To: <179301@nixpkgs.nixlore.dev>
References: <179301@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179301#issuecomment-1169214944
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Wondering what to do about CA bundle path.

I don't think using `${cacert}/etc/ssl/certs/ca-bundle.crt` would be correct.
I could patch `configure.py` to accept `/etc/ssl/certs/ca-certificates.crt` even though that path doesn't exist in the sandbox.
