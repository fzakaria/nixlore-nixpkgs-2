From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `captive-browser` does not start
Date: Wed, 02 Nov 2022 22:20:51 +0000
Message-ID: <199200.c1301412812@nixpkgs.nixlore.dev>
In-Reply-To: <199200@nixpkgs.nixlore.dev>
References: <199200@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/199200#issuecomment-1301412812
X-GitHub-Login: pennae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

upstream confirms it's a bug they've fixed in https://github.com/NetworkConfiguration/dhcpcd/commit/38befd4e867583002b96ec39df733585d74c4ff5. might be a patch we'd want to backport until a new dhcpcd version is released? @edolstra
