From: "ajs124" <ajs124@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nss: add option to use p11-kit
Date: Wed, 02 Sep 2020 01:29:08 +0000
Message-ID: <96763.c685226731@nixpkgs.nixlore.dev>
In-Reply-To: <96763@nixpkgs.nixlore.dev>
References: <96763@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96763#issuecomment-685226731
X-GitHub-Login: ajs124
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I might be mixing things up, but [certdata2pem](https://github.com/NixOS/nixpkgs/blob/master/pkgs/data/misc/cacert/default.nix#L10) is already how nixpkgs/nixos is getting its ca certs. From nss. So why extract them here again?
