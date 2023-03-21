From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] epoll-shim: init at unstable-2023-02-05
Date: Tue, 21 Mar 2023 16:38:51 +0000
Message-ID: <222380.c1478192590@nixpkgs.nixlore.dev>
In-Reply-To: <222380@nixpkgs.nixlore.dev>
References: <222380@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222380#issuecomment-1478192590
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@OfBorg build epoll-shim epoll-shim.tests pkgsCross.x86_64-freebsd.epoll-shim pkgsCross.x86_64-netbsd.epoll-shim
