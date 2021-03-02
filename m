From: "alexarice" <alexarice@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Agda fails to build Hello world
Date: Tue, 02 Mar 2021 11:13:57 +0000
Message-ID: <114787.c788830731@nixpkgs.nixlore.dev>
In-Reply-To: <114787@nixpkgs.nixlore.dev>
References: <114787@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/114787#issuecomment-788830731
X-GitHub-Login: alexarice
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> **Expected behavior**
> Agda should find the standard library.
> 

Could you try 
```
agda -l standard-library-1.5 leftpad.agda
```
and see if this resolves the issue. Nix lets agda know where it can find the standard library, but does not tell it to use it.

> **Additional context**
> There's no documentation on how to make a usable Agda environment in NixOS.
> 

Does this not contain the information you need? https://nixos.org/manual/nixpkgs/stable/#agda if not there is a current pr (https://github.com/NixOS/nixpkgs/pull/110491) trying to improve this documentation
