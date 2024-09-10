From: "adisbladis" <adisbladis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3: fix overriding of interpreters, closes #163639
Date: Tue, 10 Sep 2024 03:16:45 +0000
Message-ID: <169475.c2339526270@nixpkgs.nixlore.dev>
In-Reply-To: <169475@nixpkgs.nixlore.dev>
References: <169475@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/169475#issuecomment-2339526270
X-GitHub-Login: adisbladis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> but I have no good idea about how to make the interpreter overridable any other way.

We should probably break out the Python packages factory function and stop conflating overriding the interpreter with overriding the package set.
