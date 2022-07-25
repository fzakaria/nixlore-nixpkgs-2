From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qtbase: Fix build for aarch64-darwin
Date: Mon, 25 Jul 2022 13:48:28 +0000
Message-ID: <180327.c1194073363@nixpkgs.nixlore.dev>
In-Reply-To: <180327@nixpkgs.nixlore.dev>
References: <180327@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/180327#issuecomment-1194073363
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I have a patch to avoid rebuilding the stdenv:

Please do the changes in a clean way even if it triggers a stdenv rebuild. Trying to avoid rebuilds with some hacks is not necessary.
