From: "rmcgibbo" <rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] btop: init at 1.0.5
Date: Wed, 22 Sep 2021 22:13:53 +0000
Message-ID: <139018.c925368009@nixpkgs.nixlore.dev>
In-Reply-To: <139018@nixpkgs.nixlore.dev>
References: <139018@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/139018#issuecomment-925368009
X-GitHub-Login: rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Interesting. I didn't realize the default version of gcc is different on aarch64-linux.

I switched the package to use gcc11Stdenv.
