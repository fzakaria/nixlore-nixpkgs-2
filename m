From: "kevin-stuart" <kevin-stuart@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Packaging request: SiriKali
Date: Mon, 02 Oct 2023 15:57:34 +0000
Message-ID: <214950.c1743285542@nixpkgs.nixlore.dev>
In-Reply-To: <214950@nixpkgs.nixlore.dev>
References: <214950@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/214950#issuecomment-1743285542
X-GitHub-Login: kevin-stuart
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Excuse me for asking this now, but I do not quite understand what I am seeing.

When I go to https://search.nixos.org and choose "unstable" as channel, I can find a result for sirikali now.

However, if I run `nix-shell -p sirikali` as advised, I get an error:
```
error: undefined variable 'sirikali'

       at «string»:1:107:

            1| {...}@args: with import <nixpkgs> args; (pkgs.runCommandCC or pkgs.runCommand) "shell" { buildInputs = [ (sirikali) ]; } ""
             |
                       ^
(use '--show-trace' to show detailed location information)
```
I then noticed that it says
```
Platforms
This package is not available on any platform.
```
in the lower right of the package of the expanded package details.

What is going on? This is the first time I have a nix package, that I found that behaves this way. Am I doing something wrong? Or is there more to this problem I am seeing?

Is it correct to reply here? Or should I have created a new issue for this? If I do not get feedback here after some time, I think I will open a new issue, but for now, I try to reply here to see if I can get help.
