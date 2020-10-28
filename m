From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: GCC with -r fails on gcc 8 and earlier
Date: Wed, 28 Oct 2020 20:09:35 +0000
Message-ID: <101956.c718179944@nixpkgs.nixlore.dev>
In-Reply-To: <101956@nixpkgs.nixlore.dev>
References: <101956@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/101956#issuecomment-718179944
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Why are you using "-o" flag instead of "-c"?

https://stackoverflow.com/questions/6570034/why-does-the-r-option-relocatable-make-ld-not-find-any-libraries
