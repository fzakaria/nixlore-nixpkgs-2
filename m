From: "chasecaleb" <chasecaleb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: dockerTools: prune and improve examples
Date: Thu, 17 Nov 2022 16:49:23 +0000
Message-ID: <139895.c1318919454@nixpkgs.nixlore.dev>
In-Reply-To: <139895@nixpkgs.nixlore.dev>
References: <139895@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/139895#issuecomment-1318919454
X-GitHub-Login: chasecaleb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@roberth Can you elaborate on why using `contents` instead of `buildEnv` is wrong? Looking through the nixpkgs manual, I see that although [examples for dockerTools.buildImage](https://nixos.org/manual/nixpkgs/unstable/#ssec-pkgs-dockerTools-buildImage) use `copyToRoot = pkgs.buildEnv { .. }`, the [example for dockerTools.buildLayeredImage](https://nixos.org/manual/nixpkgs/unstable/#ssec-pkgs-dockerTools-buildLayeredImage) uses `contents = [ pkgs.hello ]`.
