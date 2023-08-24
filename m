From: "qjoly" <qjoly@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cilium-cli: 0.14.3 -> 0.15.6
Date: Thu, 24 Aug 2023 06:42:05 +0000
Message-ID: <250921.c1691093079@nixpkgs.nixlore.dev>
In-Reply-To: <250921@nixpkgs.nixlore.dev>
References: <250921@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/250921#issuecomment-1691093079
X-GitHub-Login: qjoly
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Result of `nixpkgs-review pr 250921` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)
> 1 package failed to build:
> 
> ```
> last 10 log lines:                                                                                                                                                         
>        > ?    github.com/cilium/cilium-cli/cmd/cilium [no test files]                                                                                                             
>        > checkPhase completed in 1 minutes 22 seconds                                                                                                                             
>        > installing                                                                                                                                                               
>        > post-installation fixup                                                                                                                                                  
>        > shrinking RPATHs of ELF executables and libraries in /nix/store/rcx57iqg7ng0i9yag34h4diwyljx23js-cilium-cli-0.15.6                                                       
>        > shrinking /nix/store/rcx57iqg7ng0i9yag34h4diwyljx23js-cilium-cli-0.15.6/bin/cilium                                                                                       
>        > checking for references to /build/ in /nix/store/rcx57iqg7ng0i9yag34h4diwyljx23js-cilium-cli-0.15.6...                                                                   
>        > patching script interpreter paths in /nix/store/rcx57iqg7ng0i9yag34h4diwyljx23js-cilium-cli-0.15.6                                                                       
>        > stripping (with command strip and flags -S -p) in  /nix/store/rcx57iqg7ng0i9yag34h4diwyljx23js-cilium-cli-0.15.6/bin                                                     
>        > running install tests 
> ```

https://github.com/NixOS/nixpkgs/pull/250921

1 package built:
cilium-cli

The error is fixed
