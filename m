From: "kira-bruneau" <kira-bruneau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: kubens
Date: Thu, 04 Nov 2021 22:13:07 +0000
Message-ID: <144660.c961473013@nixpkgs.nixlore.dev>
In-Reply-To: <144660@nixpkgs.nixlore.dev>
References: <144660@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/144660#issuecomment-961473013
X-GitHub-Login: kira-bruneau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@arbourd It looks like `kubens` is already provided in the `kubectx` package:
```
> nix shell nixpkgs#kubectx -c kubens --help
USAGE:
  kubens                    : list the namespaces in the current context
  kubens <NAME>             : change the active namespace of current context
  kubens -                  : switch to the previous namespace in this context
  kubens -c, --current      : show the current namespace
  kubens -h,--help          : show this message
  kubens -V,--version       : show version
```
