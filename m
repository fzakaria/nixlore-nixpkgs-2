From: "wheelsandmetal" <wheelsandmetal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Add support for static capnproto libs
Date: Tue, 03 Nov 2020 12:54:48 +0000
Message-ID: <102084.c721098738@nixpkgs.nixlore.dev>
In-Reply-To: <102084@nixpkgs.nixlore.dev>
References: <102084@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/102084#issuecomment-721098738
X-GitHub-Login: wheelsandmetal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not too versed on the differences between ar archives (`.a`) and libtool archives (`.la`), it's possible that I'm not using the libtool files correctly. 

I'm trying to compile a project, which uses the capnproto libs, with the `-static` flag. It doesn't work with `pkgs.capnproto`

I didn't know about `pkgsStatic` but I also get the build error. I don't understand how `pkgsStatic` works so no Idea how to fix that.

On another note, why is there so many different ways to have static packages? There seems to be `enableStatic`, and `static` overrides with different defaults and also `pkgsStatic`?
