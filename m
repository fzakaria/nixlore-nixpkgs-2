From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gimp plugin wavelet-sharpen replaces gimp on upgrade
Date: Fri, 05 Mar 2021 15:05:35 +0000
Message-ID: <114995.c791476509@nixpkgs.nixlore.dev>
In-Reply-To: <114995@nixpkgs.nixlore.dev>
References: <114995@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/114995#issuecomment-791476509
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Ugh, I can’t wait for `nix-env` to be abandoned.
> 

To be fair, we would need to also get rid of this behaviour:

```
nix-repl> builtins.parseDrvName "gimp-2.10.22-plugin-wavelet-sharpen-0.1.2"
{ name = "gimp"; version = "2.10.22-plugin-wavelet-sharpen-0.1.2"; }
```
