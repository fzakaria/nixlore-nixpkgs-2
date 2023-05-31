From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] texinfo: add support for epub
Date: Wed, 31 May 2023 19:23:24 +0000
Message-ID: <235203.c1570807013@nixpkgs.nixlore.dev>
In-Reply-To: <235203@nixpkgs.nixlore.dev>
References: <235203@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/235203#issuecomment-1570807013
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I _suspect_ it will be problematic to add this dependency for the default version of texinfo which is used in very deep dependencies (including `stdenv` on `*-linux`).
