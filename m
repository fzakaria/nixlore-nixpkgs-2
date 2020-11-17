From: "kfiz" <kfiz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gst-plugins-bad-1.18.0 does not build on Darwin
Date: Tue, 17 Nov 2020 18:52:07 +0000
Message-ID: <104062.c729130668@nixpkgs.nixlore.dev>
In-Reply-To: <104062@nixpkgs.nixlore.dev>
References: <104062@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/104062#issuecomment-729130668
X-GitHub-Login: kfiz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @kfiz
> 
> https://github.com/videolabs/libmicrodns has tags `darwin` `ios` on the right so chances are that
> 
> https://github.com/NixOS/nixpkgs/blob/08e6c4d00175aa8f026aea12e03b601787d69658/pkgs/development/libraries/libmicrodns/default.nix#L29
> 
> isn't true and that it works on Darwin.
> Could you try
> 
> ```diff
> -platforms = platforms.linux;
> +platforms = platforms.unix;
> ```
> 
> in there?

leads to
``Package ‘libpciaccess-0.16’ in .../nixpkgs/pkgs/servers/x11/xorg/default.nix:1135 is not supported on ‘x86_64-darwin’, refusing to evaluate.``
