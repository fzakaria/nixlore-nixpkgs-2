From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] lexicon: 3.9.4 -> 3.11.2
Date: Thu, 02 Jun 2022 14:40:27 +0000
Message-ID: <175939.c1144946667@nixpkgs.nixlore.dev>
In-Reply-To: <175939@nixpkgs.nixlore.dev>
References: <175939@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/175939#issuecomment-1144946667
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

poetry2nix is highly discouraged as it can pin vurnable dependencies and cause weird eval errors when dependencies are no longer compatible instead of build failures. Also adds it more files into nixpkgs which bloats the repository size.

If you require other versions of dependency the Python Team highly recommends to use [package overrides](https://github.com/NixOS/nixpkgs/blob/master/doc/languages-frameworks/python.section.md#how-to-override-a-python-package-how-to-override-a-python-package).
