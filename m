From: "Lillecarl" <Lillecarl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: tor-browser-bundle-bin segmentation fault
Date: Tue, 08 Aug 2023 21:24:49 +0000
Message-ID: <146401.c1670328081@nixpkgs.nixlore.dev>
In-Reply-To: <146401@nixpkgs.nixlore.dev>
References: <146401@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/146401#issuecomment-1670328081
X-GitHub-Login: Lillecarl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@felschr @panicgh @joachifm @hax404 You're listed as maintainers, should this stay broken or could hardenedmalloc we opt-in rather than "opt-out"? It'd be a non-breaking change for everyone consuming the package with inputs as-is today if switched.
