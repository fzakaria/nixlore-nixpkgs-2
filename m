From: "wamserma" <wamserma@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/79] staging-next: 21.11 iteration 8 - 2022-02-28
Date: Mon, 28 Feb 2022 13:21:38 +0000
Message-ID: <162184.c1054251467@nixpkgs.nixlore.dev>
In-Reply-To: <162184@nixpkgs.nixlore.dev>
References: <162184@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/162184#issuecomment-1054251467
X-GitHub-Login: wamserma
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A significant amount of failed packages is due to a timeout in the tests of libsrtp:
https://hydra.nixos.org/build/168366511/nixlog/4/tail
and an OOM in the tests of python3Packages.xmltodict:
https://hydra.nixos.org/build/168326489/nixlog/1/tail
