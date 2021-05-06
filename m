From: "Pacman99" <Pacman99@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lib/modules: pass specialArgs to modules
Date: Thu, 06 May 2021 23:28:03 +0000
Message-ID: <121870.c833943425@nixpkgs.nixlore.dev>
In-Reply-To: <121870@nixpkgs.nixlore.dev>
References: <121870@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121870#issuecomment-833943425
X-GitHub-Login: Pacman99
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> It's sad that this is eval-config instead of a submodule. Didn't someone try that? I'll assume it wasn't feasible for legacy reasons.

Wouldn't this change still be necessary even if its a submodule? I'm pretty sure you would still have to pass `specialArgs` to the submodule.
