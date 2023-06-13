From: "baloo" <baloo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixosTest: adds support for lib.extend
Date: Tue, 13 Jun 2023 18:19:45 +0000
Message-ID: <235874.c1589812670@nixpkgs.nixlore.dev>
In-Reply-To: <235874@nixpkgs.nixlore.dev>
References: <235874@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/235874#issuecomment-1589812670
X-GitHub-Login: baloo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`lib.extend` is something you can do in your overlay. And if you evaluate a system with it, it would work. But this would not carry over to the nixos evaluation used in the `nixosTests` because the non-customized version of lib is used.
