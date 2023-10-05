From: "Flakebi" <Flakebi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/dex: fix start with latest systemd update
Date: Thu, 05 Oct 2023 07:05:53 +0000
Message-ID: <258853.c1748213037@nixpkgs.nixlore.dev>
In-Reply-To: <258853@nixpkgs.nixlore.dev>
References: <258853@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/258853#issuecomment-1748213037
X-GitHub-Login: Flakebi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I guess it makes sense to uncomment the `ProtectSystem=strict` then.
There’s some discussion about the same issue for paperless in #259056.
