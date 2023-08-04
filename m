From: "adisbladis" <adisbladis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: python3.pkgs.pex vendoring fails
Date: Fri, 04 Aug 2023 03:41:16 +0000
Message-ID: <246448.c1664926595@nixpkgs.nixlore.dev>
In-Reply-To: <246448@nixpkgs.nixlore.dev>
References: <246448@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/246448#issuecomment-1664926595
X-GitHub-Login: adisbladis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> sandbox = true

Sandboxed builds do not work inside Docker as we can't create required namespaces from an unprivileged container.
