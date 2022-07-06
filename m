From: "yihuang" <yihuang@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] apple_sdk_11_0: make available for use on x86_64-darwin
Date: Wed, 06 Jul 2022 07:38:54 +0000
Message-ID: <176661.c1175888113@nixpkgs.nixlore.dev>
In-Reply-To: <176661@nixpkgs.nixlore.dev>
References: <176661@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/176661#issuecomment-1175888113
X-GitHub-Login: yihuang
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > I was able to use [this patch](https://gist.github.com/reckenrode/6ece414820e3d70af07ee14824b4cd03) on top of the 11.0 SDK branch to build talosctl on x86_64-darwin. I assume other Go packages should also build, but I didn’t test them.
> 
> > If you build using `xcbuild`, you will need to override its `stdenv` ...
> 
> `go` uses `xcbuild`, I guess that needs to be handled as well?
> 
> https://github.com/NixOS/nixpkgs/blob/934a622f7ecf9bc18940e799bdc5f2b7c0c213a5/pkgs/development/compilers/go/1.18.nix#L77

Exactly, override the xcbuild fixed my case, thanks, hope this get merged soon 🙏
