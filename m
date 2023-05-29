From: "makuru-org" <makuru-org@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: PGP is broken for yubikey
Date: Mon, 29 May 2023 07:12:45 +0000
Message-ID: <233638.c1566668672@nixpkgs.nixlore.dev>
In-Reply-To: <233638@nixpkgs.nixlore.dev>
References: <233638@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/233638#issuecomment-1566668672
X-GitHub-Login: makuru-org
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

what solved it for me is changing the ccid driver too yubikey neo with the `  services.pcscd.plugins = [ pkgs.libykneomgr  ];
` setting
