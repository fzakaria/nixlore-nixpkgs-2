From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] python3.pkgs.scipy: 1.10.1 -> 1.11.1 & more
Date: Thu, 13 Jul 2023 13:58:48 +0000
Message-ID: <239969.c1634297807@nixpkgs.nixlore.dev>
In-Reply-To: <239969@nixpkgs.nixlore.dev>
References: <239969@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/239969#issuecomment-1634297807
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Everything works now - there are `meson-python.setupHook`, and `pypaBuildHook`. Cross compilation works, and blas overriding works as documented. Git history is not that pretty, as there have been many ideas implemented and changed but it can be rebased somehow.
