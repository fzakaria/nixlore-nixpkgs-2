From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] z3: use python3
Date: Thu, 01 Dec 2022 23:15:29 +0000
Message-ID: <202797.c1334568490@nixpkgs.nixlore.dev>
In-Reply-To: <202797@nixpkgs.nixlore.dev>
References: <202797@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/202797#issuecomment-1334568490
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

acl2 uses [python2 explicitly](https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/interpreters/acl2/default.nix#L3). Lets try replacing that with python3
