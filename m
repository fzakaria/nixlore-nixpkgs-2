From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zstd: install static libraries to dev
Date: Sat, 20 Jun 2020 16:11:10 +0000
Message-ID: <90218.c647014766@nixpkgs.nixlore.dev>
In-Reply-To: <90218@nixpkgs.nixlore.dev>
References: <90218@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/90218#issuecomment-647014766
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, I also think the explicit way seemed less problematic (generally).  One stumbling point is that pkgconfig (and maybe other tools) can have just a single libdir.
