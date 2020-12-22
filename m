From: "matt-snider" <matt-snider@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jdt-language-server: init at 1.8.0
Date: Tue, 22 Dec 2020 20:34:14 +0000
Message-ID: <99330.c749763011@nixpkgs.nixlore.dev>
In-Reply-To: <99330@nixpkgs.nixlore.dev>
References: <99330@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/99330#issuecomment-749763011
X-GitHub-Login: matt-snider
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@fzakaria Thank you for having a look! I hope everything is alright on your end as well.

> I'm not sure where GRADLE_HOME comes into the picture here ?

This was just a response to my previous comment that I was having issues, but I had set GRADLE_HOME incorrectly in the environment where I started the language server. 

> > It works for me, but is a bit buggy in some projects. This might be due to my particular setup though.
>
> Does not inspire confidence in submission. Should a package be included if that's the current state ? Maybe it needs the broken attribute then.

This is true, but I believe said bugginess & uncertainty is a result of two factors. (1) jdt-language-server is unfortunately not well documented and I've had to rely on digging through code to fix issues along the way, and (2) most people use jdt-language-server through [vscode-java](https://github.com/redhat-developer/vscode-java), but I use neovim and [LanguageClient-neovim](https://github.com/autozimu/LanguageClient-neovim), for which there isn't tonnes of good info on how it should be integrated. I've been using this setup for a few months now, and it mostly works. Issues that I have, I believe are due to my setup and the language server itself being not that great, and not due to packaging. I wish there were another good option for a Java language server, but it doesn't seem there is.
