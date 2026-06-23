From: "YoshiRulz" <YoshiRulz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `pkgsStatic.cachix` fails to build
Date: Tue, 23 Jun 2026 05:17:26 +0000
Message-ID: <188401.c4775832627@nixpkgs.nixlore.dev>
In-Reply-To: <188401@nixpkgs.nixlore.dev>
References: <188401@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/188401#issuecomment-4775832627
X-GitHub-Login: YoshiRulz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

FWIW, bisect points to 2b9ec87c4e4380a420923a2610289bc9444ee132. At 67ddf0d0685f09402efcd2dddf4a2dbb136a8a2a (= `2b9ec87c4e^`), it finishes building and the output has a < 100 MiB closure.
