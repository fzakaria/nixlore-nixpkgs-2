From: "taku0" <taku0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Firefox and Thinderbird misuse `config`
Date: Sun, 04 Apr 2021 03:02:18 +0000
Message-ID: <117983.c812961946@nixpkgs.nixlore.dev>
In-Reply-To: <117983@nixpkgs.nixlore.dev>
References: <117983@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/117983#issuecomment-812961946
X-GitHub-Login: taku0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have understood the problem. We cannot detect the system locale via `config.i18n.defaultLocale`. So, what should we do?
I personally (mis)use `~/.nixpkgs/config.nix` to set `i18n.defaultLocale` for the packages.
