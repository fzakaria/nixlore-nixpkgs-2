From: "bobrik" <bobrik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] darwin.cctools: use clang for as on aarch64-darwin
Date: Tue, 09 Mar 2021 20:45:32 +0000
Message-ID: <115167.c794431445@nixpkgs.nixlore.dev>
In-Reply-To: <115167@nixpkgs.nixlore.dev>
References: <115167@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115167#issuecomment-794431445
X-GitHub-Login: bobrik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I assume this will be getting wrapped clang by looking at the path. Is unwrapped clang supported here, or is unwrapped clang too bare?

I think you nailed it here. I tested again and having the full path to unwrapped clang seems to remove the warnings, while wrapped one keeps them. Not sure how to make `cctools` execute unwrapped clang properly, any ideas?
