From: "Kranzes" <Kranzes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] discord-openasar: init at e087078
Date: Wed, 07 Sep 2022 16:53:09 +0000
Message-ID: <189484.c1239645369@nixpkgs.nixlore.dev>
In-Reply-To: <189484@nixpkgs.nixlore.dev>
References: <189484@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189484#issuecomment-1239645369
X-GitHub-Login: Kranzes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> so `openasar.{stable,ptb,canary}`?

No, openasar on its own is useless anyway just do `pkgs.discord-canary.override { withOpenASAR = true; };`.
