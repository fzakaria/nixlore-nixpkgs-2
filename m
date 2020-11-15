From: "stigtsp" <stigtsp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nix-generate-from-perl failed for AnyEvent::AIO
Date: Sun, 15 Nov 2020 22:14:14 +0000
Message-ID: <103603.c727645996@nixpkgs.nixlore.dev>
In-Reply-To: <103603@nixpkgs.nixlore.dev>
References: <103603@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/103603#issuecomment-727645996
X-GitHub-Login: stigtsp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi there,

[META.yml](https://metacpan.org/source/MLEHMANN/AnyEvent-AIO-1.1/META.yml) in the upstream `AnyEvent::AIO` package is JSON and not YAML. This is the likely reason for `CPAN::Meta::YAML` failing.
