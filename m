From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos installer tests fail
Date: Wed, 26 Aug 2020 15:32:29 +0000
Message-ID: <96361.c680954544@nixpkgs.nixlore.dev>
In-Reply-To: <96361@nixpkgs.nixlore.dev>
References: <96361@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/96361#issuecomment-680954544
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Note that installer shouldn't need the patch.  It should have binary `gnum4` already (if it needs it).  EDIT: the commit where it supposedly started has been merged for about half a year.
