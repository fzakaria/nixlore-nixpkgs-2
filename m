From: "rmcgibbo" <rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Issue with maturinBuildHook during cross-compilation
Date: Tue, 09 Mar 2021 20:06:10 +0000
Message-ID: <115601.c794387656@nixpkgs.nixlore.dev>
In-Reply-To: <115601@nixpkgs.nixlore.dev>
References: <115601@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/115601#issuecomment-794387656
X-GitHub-Login: rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah, I've tried including it both in nativeBuildInputs and buildInputs, with no luck. (pythonX is getting passed in from https://github.com/rmcgibbo/pyfst/blob/3fa9ba1b9a772c7987864307ed32dc2d0053e1be/.github/workflows/test.yml#L49)
