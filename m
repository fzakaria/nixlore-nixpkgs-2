From: "yihuang" <yihuang@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rocksdb: fix cross-compiling on darwin
Date: Wed, 22 Feb 2023 23:05:34 +0000
Message-ID: <216450.c1440975908@nixpkgs.nixlore.dev>
In-Reply-To: <216450@nixpkgs.nixlore.dev>
References: <216450@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216450#issuecomment-1440975908
X-GitHub-Login: yihuang
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > > Do you have an example in mind? I assume you mean when cross-compiling -- that does sound weird.
> 
> > 
> 
> > [zstd](https://github.com/NixOS/nixpkgs/blob/master/pkgs/tools/compression/zstd/default.nix#L93) cross-build fine without this prefix.
> 
> 
> 
> Are you referring to this `install_name_tool` invocation? https://github.com/NixOS/nixpkgs/blob/1ad0905d045c26fcd4a603ede2174af40cf98ecc/pkgs/tools/compression/zstd/default.nix#L93
> 
> 
> 
> That is dependant on the `buildContrib` flag, which is disabled when cross-compiling: https://github.com/NixOS/nixpkgs/blob/1ad0905d045c26fcd4a603ede2174af40cf98ecc/pkgs/tools/compression/zstd/default.nix#L8

I see, that makes sense, thanks
