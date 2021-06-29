From: "prusnak" <prusnak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openmpi: make fortran support optional, disable fortran on aarch64-darwin
Date: Tue, 29 Jun 2021 09:17:55 +0000
Message-ID: <127694.c870427377@nixpkgs.nixlore.dev>
In-Reply-To: <127694@nixpkgs.nixlore.dev>
References: <127694@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/127694#issuecomment-870427377
X-GitHub-Login: prusnak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I suspect none of them really know/care about fortran...

FWIW this breakage https://github.com/NixOS/nixpkgs/issues/127608#issuecomment-865220282 is not limited to fortran - I have seen it in other aarch64-darwin nixpkgs builds, so it might get fixed eventually by someone fixing the breakage in some other affected package. :-)
