From: "fps" <fps@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xonotic: fix a couple of bugs
Date: Wed, 10 Jun 2020 07:10:42 +0000
Message-ID: <90019.c641779308@nixpkgs.nixlore.dev>
In-Reply-To: <90019@nixpkgs.nixlore.dev>
References: <90019@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/90019#issuecomment-641779308
X-GitHub-Login: fps
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh and i just confirmed that 

cl_capturevideo 1

works now to capture videos during the game.. Which doesn't work in the original derivation either because libvorbis/theora/ogg are not linked against and patchElf'ed in (they are looked up at runtime).
