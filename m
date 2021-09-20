From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: vimrcConfig fails on darwin
Date: Mon, 20 Sep 2021 09:06:02 +0000
Message-ID: <113239.c922749724@nixpkgs.nixlore.dev>
In-Reply-To: <113239@nixpkgs.nixlore.dev>
References: <113239@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/113239#issuecomment-922749724
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

if you look into vim-utils.nix , you can see it's `customRC` and not `customRc`
