From: "hisbaan" <hisbaan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: didyoumean: 1.1.0 -> 1.1.3
Date: Fri, 05 Aug 2022 03:56:35 +0000
Message-ID: <184088.c1206014663@nixpkgs.nixlore.dev>
In-Reply-To: <184088@nixpkgs.nixlore.dev>
References: <184088@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/184088#issuecomment-1206014663
X-GitHub-Login: hisbaan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm running into some issues trying to test it to ensure it's doing what I want it to. I'm going to the directory with `didyoumean/default.nix` in it and running `nix-build` but I'm running into issues regarding `installShellFiles` being undefined:
```
error: undefined variable 'installShellFiles'

       at /home/hisbaan/projects/nixpkgs/pkgs/tools/misc/didyoumean/default.nix:34:25:

           33|
           34|   nativeBuildInputs = [ installShellFiles ];
             |                         ^
           35|   postInstall = ''
```
Any pointers? I wasn't able to find anything searching through the web
