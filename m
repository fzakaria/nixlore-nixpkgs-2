From: "Flakebi" <Flakebi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] waffle: 1.6.1 -> 1.7.0
Date: Tue, 23 Mar 2021 13:40:22 +0000
Message-ID: <117346.c804911428@nixpkgs.nixlore.dev>
In-Reply-To: <117346@nixpkgs.nixlore.dev>
References: <117346@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117346#issuecomment-804911428
X-GitHub-Login: Flakebi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Meson uses CMake as a fallback dependency resolution method and it likely is not necessary here. The message about cmake not being found is purely informational.

I think it’s needed in this case. 1.6.1 compiled fine without cmake but 1.7.0 fails to compile without it :)
