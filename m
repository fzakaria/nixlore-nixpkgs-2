From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: cpython dev headers
Date: Thu, 03 Nov 2022 11:41:14 +0000
Message-ID: <199037.c1301977681@nixpkgs.nixlore.dev>
In-Reply-To: <199037@nixpkgs.nixlore.dev>
References: <199037@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/199037#issuecomment-1301977681
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Mixing python versions like you do is usually a bad idea and in some situations totally unsupported.

You get the headers in the normal package. NixOS does dev packages differently and some have an dev output. You can get that programmatically with lib.getDev pkgs.python3.
If you need the PC files you want the source which you can get via python3.src.

Also NixOS is not Debian based and does things differently.
