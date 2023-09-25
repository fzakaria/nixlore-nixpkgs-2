From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lua/liblpeg: init at 1.0.2-1
Date: Mon, 25 Sep 2023 09:32:33 +0000
Message-ID: <257003.c1733303548@nixpkgs.nixlore.dev>
In-Reply-To: <257003@nixpkgs.nixlore.dev>
References: <257003@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257003#issuecomment-1733303548
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A lot of this looks darwin specific. I would suggest to move it to neovim/default.nix and replace/override lpeg with this only on darwin.
