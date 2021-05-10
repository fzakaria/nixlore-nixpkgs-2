From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Slim libc on all platforms
Date: Mon, 10 May 2021 12:58:57 +0000
Message-ID: <122416.c836668293@nixpkgs.nixlore.dev>
In-Reply-To: <122416@nixpkgs.nixlore.dev>
References: <122416@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/122416#issuecomment-836668293
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Is it even feasible to split (all of) these in some sensible way?  The way it's in our current glibc, the `iconv()` symbol is in libc.so.
