From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] vimPlugins.overseer-nvim: init at 2023-07-30
Date: Tue, 01 Aug 2023 13:22:12 +0000
Message-ID: <246470.c1660308354@nixpkgs.nixlore.dev>
In-Reply-To: <246470@nixpkgs.nixlore.dev>
References: <246470@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/246470#issuecomment-1660308354
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

have you tried running its testsuite ? it's opt in for lua packages because the infra is not perfect yet: 
IIRC `    doCheck = true;` should try to run `luarocks test` by default.
