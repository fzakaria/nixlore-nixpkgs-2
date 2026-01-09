From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Python: `overridePythonAttrs` should support `final: prev:` style overrides
Date: Fri, 09 Jan 2026 03:39:28 +0000
Message-ID: <258246.c3726955628@nixpkgs.nixlore.dev>
In-Reply-To: <258246@nixpkgs.nixlore.dev>
References: <258246@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/258246#issuecomment-3726955628
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Here is the recovered comment thanks to @doronbehar. The 

PR #477208 will solve the `overrideStdenvCompat`'s technical difficulty to have `finalAttrs`. The remaining question is whether we feel like enabling it for `overridePythonAttrs`.

I personally hope to push `overrideAttrs`, but recognize that `overridePythonAttrs` are still widely used and that Python packages' `overrideAttrs` interface still has some unsettled parts (e.g., the `check`/`installCheck`-attributes).
