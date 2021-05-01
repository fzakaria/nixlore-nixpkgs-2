From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: cffi: ModuleNotFoundError: No module named '_cffi_backend'
Date: Sat, 01 May 2021 15:39:06 +0000
Message-ID: <120718.c830651405@nixpkgs.nixlore.dev>
In-Reply-To: <120718@nixpkgs.nixlore.dev>
References: <120718@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/120718#issuecomment-830651405
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For me, `nix-build -E "with import ./. { }; (home-assistant.override { python3 = python39; }).overridePythonAttrs (_: { doCheck = false; })"` works just fine.
