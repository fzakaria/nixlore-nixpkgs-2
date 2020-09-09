From: "acowley" <acowley@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Blender segfaults on OpenCL render
Date: Wed, 09 Sep 2020 06:54:34 +0000
Message-ID: <97401.c689348155@nixpkgs.nixlore.dev>
In-Reply-To: <97401@nixpkgs.nixlore.dev>
References: <97401@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/97401#issuecomment-689348155
X-GitHub-Login: acowley
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I guess I should have turned up that link first given my prior involvement! 😜

@danieldk Could we substitute a `mesa_rocm` at runtime instead? Perhaps via ICD, or `LD_LIBRARY_PATH`, or even `LD_PRELOAD`?
