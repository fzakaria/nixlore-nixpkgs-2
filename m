From: "lopsided98" <lopsided98@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libgpiod: fix Python bindings
Date: Sun, 06 Aug 2023 19:58:43 +0000
Message-ID: <247435.c1666955782@nixpkgs.nixlore.dev>
In-Reply-To: <247435@nixpkgs.nixlore.dev>
References: <247435@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/247435#issuecomment-1666955782
X-GitHub-Login: lopsided98
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can add something to the changelog, but most users shouldn't notice any change. The standard way to access the Python bindings was already through `python3Packages.libgpiod`, so users should only notice this change if they manually passed `enablePython` to libgpiod or if they depended on the C library being in the same package as the Python bindings.
