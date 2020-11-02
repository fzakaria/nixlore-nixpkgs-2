From: "freezeboy" <freezeboy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Add support for static capnproto libs
Date: Mon, 02 Nov 2020 16:59:03 +0000
Message-ID: <102084.c720597824@nixpkgs.nixlore.dev>
In-Reply-To: <102084@nixpkgs.nixlore.dev>
References: <102084@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/102084#issuecomment-720597824
X-GitHub-Login: freezeboy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`pkgs.capnproto` already contains the .la files, isn't it enough ?

If you want `pkgsStatic.capnproto` is also available with a musl libc variant. (Edit: oops doesn't compile)
