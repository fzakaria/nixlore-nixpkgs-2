From: "smancill" <smancill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: darwin: importing numpy fails because libblas.dylib cannot be found
Date: Tue, 31 Aug 2021 01:54:05 +0000
Message-ID: <136256.c908832602@nixpkgs.nixlore.dev>
In-Reply-To: <136256@nixpkgs.nixlore.dev>
References: <136256@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/136256#issuecomment-908832602
X-GitHub-Login: smancill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That wrong `libblas` _install name_ should also be the reason for #107747.

I will try fixing it and recompiling NumPy and see.
