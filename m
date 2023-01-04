From: "McSinyx" <McSinyx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] phylactery: use buildGoModule
Date: Wed, 04 Jan 2023 07:01:46 +0000
Message-ID: <208980.c1370550667@nixpkgs.nixlore.dev>
In-Reply-To: <208980@nixpkgs.nixlore.dev>
References: <208980@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208980#issuecomment-1370550667
X-GitHub-Login: McSinyx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Upstream here: what's the purpose of this?  Phylactery does not and will not use any third party module, so `buildGoModule` is unnecessary.  Is `buildGoPackage` being deprecated?
