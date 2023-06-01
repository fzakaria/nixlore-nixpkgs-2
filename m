From: "thufschmitt" <thufschmitt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `fetchurl` doesn't strip url anchors from the file name of the resulting downloaded file
Date: Thu, 01 Jun 2023 07:37:37 +0000
Message-ID: <235340.c1571516576@nixpkgs.nixlore.dev>
In-Reply-To: <235340@nixpkgs.nixlore.dev>
References: <235340@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/235340#issuecomment-1571516576
X-GitHub-Login: thufschmitt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Moving to NixOS/nixpkgs as this is about the nixpkgs fetchurl builder.

I've no idea whether that's something that would be fixed, but note that you can manually specify a `name` when calling `fetchurl`, which would probably solve your issue
