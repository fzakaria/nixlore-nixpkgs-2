From: "de11n" <de11n@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cudaPackages.autoAddOpenGLRunpathHook: don't skip shared libraries
Date: Tue, 22 Aug 2023 01:02:05 +0000
Message-ID: <250639.c1687259052@nixpkgs.nixlore.dev>
In-Reply-To: <250639@nixpkgs.nixlore.dev>
References: <250639@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/250639#issuecomment-1687259052
X-GitHub-Login: de11n
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I didn't test if @de11n's original use-case (static libraries) is still handled correctly

My original implementation used `--print-rpath` so I'm confident it works for my use cases. I apparently did not sufficiently test the switch to `--print-interpreter`.
