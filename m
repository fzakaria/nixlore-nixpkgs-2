From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: fetchurl changes file name
Date: Mon, 20 Jul 2020 15:03:13 +0000
Message-ID: <93520.c661095601@nixpkgs.nixlore.dev>
In-Reply-To: <93520@nixpkgs.nixlore.dev>
References: <93520@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/93520#issuecomment-661095601
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If it's no longer a single file, the fixed-output hash of the result changes by definition, so we can't simply change the default there.

It could e.g. be a parameter that you'd pass to the `fetchurl` call in case you wanted.  Perhaps it would be useful to even allow specifying a longer chain of directories (say, `share/fonts/opentype` in this case).
