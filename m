From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] wasmer: rework to use upstream build system
Date: Sat, 26 Nov 2022 11:40:29 +0000
Message-ID: <203033.c1328030504@nixpkgs.nixlore.dev>
In-Reply-To: <203033@nixpkgs.nixlore.dev>
References: <203033@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/203033#issuecomment-1328030504
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Breaks build on darwin: https://github.com/wasmerio/wasmer/blob/3a105194470a955ba663509fc8dae60d3085717c/Makefile#L726
