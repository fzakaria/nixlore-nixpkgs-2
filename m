From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mitm6: init at 0.3.0
Date: Tue, 08 Aug 2023 11:41:59 +0000
Message-ID: <246382.c1669454671@nixpkgs.nixlore.dev>
In-Reply-To: <246382@nixpkgs.nixlore.dev>
References: <246382@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/246382#issuecomment-1669454671
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> AFAIK Nix is lazily computed, so this shouldn't be a performance impact. 

The m,any issues of `with` are well known. But using it in "one line expressions" is acceptable, while nesting `with`s is not.
