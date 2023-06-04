From: "DrRuhe" <DrRuhe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: gtoolkit
Date: Sun, 04 Jun 2023 20:55:06 +0000
Message-ID: <235084.c1575708317@nixpkgs.nixlore.dev>
In-Reply-To: <235084@nixpkgs.nixlore.dev>
References: <235084@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/235084#issuecomment-1575708317
X-GitHub-Login: DrRuhe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It seems like there are 3 things that are required for this:

- The virtual machine. This looks like a standard piece of C code, so it should not be more difficult to package than anything else. But I don't know how different GT's VM is from the standard Pharo VM, nor how easy it is to figure out its build process.
- The dynamic libraries used via FFI calls from the Pharo/GT image. Again nothing special in principle, but packaging all of them looks like a lot of work.
- The image. It should be possible to build it from a minimal Pharo image, to which packages are added one by one from source code. But figuring out the details looks like... a lot of work again.
