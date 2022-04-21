From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] musl: 1.2.2 -> 1.2.3
Date: Thu, 21 Apr 2022 12:28:05 +0000
Message-ID: <168207.c1105148592@nixpkgs.nixlore.dev>
In-Reply-To: <168207@nixpkgs.nixlore.dev>
References: <168207@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/168207#issuecomment-1105148592
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That particular failure was introduced in https://github.com/NixOS/nixpkgs/pull/149482.  But pkgsMusl.stdenv hasn't worked at all on aarch64-linux since https://github.com/NixOS/nixpkgs/pull/57339.
