From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] julia-bin: 1.8.5 -> 1.9.0
Date: Wed, 10 May 2023 12:54:18 +0000
Message-ID: <230965.c1542160047@nixpkgs.nixlore.dev>
In-Reply-To: <230965@nixpkgs.nixlore.dev>
References: <230965@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/230965#issuecomment-1542160047
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Build log: https://gist.github.com/GaetanLepage/bdeb8792cbdb10660e408d943689813a

The `codegen` test still fails. It seems to complain about some missing library.
https://github.com/JuliaLang/julia/blob/8e630552924eac54c809aa7bc30871c7df1582d3/test/compiler/codegen.jl#L684-L708
