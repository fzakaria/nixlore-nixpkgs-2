From: "lucperkins" <lucperkins@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] purescript: add aarch64-darwin to platforms list
Date: Mon, 31 Oct 2022 20:35:36 +0000
Message-ID: <198827.c1297652266@nixpkgs.nixlore.dev>
In-Reply-To: <198827@nixpkgs.nixlore.dev>
References: <198827@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/198827#issuecomment-1297652266
X-GitHub-Login: lucperkins
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@justinwoo Not that I'm aware of. Plain old `nix-build -A purescript` works fine for me on `aarch64-darwin`.

@cdepillabout That's a great question about what "platform support" ultimately means. Personally, I'm agnostic on that and would be happy to close this if platform support means something different from how I interpret it. For me, it's basically synonymous with "I can build and then run this on my machine." `nix-build -A purescript && ./result/bin/purs` works on my Mac M1, which satisfies my personal criterion. I suspect it could be because `x86_64-darwin` binaries typically run fine on Apple Silicon. But again, 100% happy to defer to others who are far closer to these issues than I am as a bystander!
