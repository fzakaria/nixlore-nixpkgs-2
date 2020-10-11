From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/networking: Add a read-only option for the FQDN
Date: Sun, 11 Oct 2020 04:56:52 +0000
Message-ID: <100155.c706650133@nixpkgs.nixlore.dev>
In-Reply-To: <100155@nixpkgs.nixlore.dev>
References: <100155@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/100155#issuecomment-706650133
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

from a user's perspective, I believe I would prefer:
```
assert failed: please provide a valid value for networking.hostname and networking.domain
```
over
```
cannot coerce null value to string
```
and I'm not even sure if a null value would produce an error, may just be coerced to ""
