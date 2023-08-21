From: "nagy" <nagy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ncdu: pie for darwin builds
Date: Mon, 21 Aug 2023 07:52:00 +0000
Message-ID: <249722.c1685829180@nixpkgs.nixlore.dev>
In-Reply-To: <249722@nixpkgs.nixlore.dev>
References: <249722@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/249722#issuecomment-1685829180
X-GitHub-Login: nagy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> while zig requires it to be true for darwin.

@AndersonTorres would it make sense to include this into `zig.hook`? I could imagine that this eventually affects other packages as well, that default to pie=false. If you agree, then we could remove this argument from this package.
