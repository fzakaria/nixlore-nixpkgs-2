From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kubectl-gadget: 0.14.0 -> 0.15.0
Date: Sat, 08 Apr 2023 13:19:41 +0000
Message-ID: <224819.c1500890578@nixpkgs.nixlore.dev>
In-Reply-To: <224819@nixpkgs.nixlore.dev>
References: <224819@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224819#issuecomment-1500890578
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Not strictly a request for change, just that we should be aware of the implications of building with CGO disabled/statically: NSS modules no longer work and DNS resolution can behave funny. So if it build and runs as a dynamically linked binary (linking to glibc for the dns resolution functions), I would prefer that.
