From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Cannot install Python3Full OpenAI module
Date: Sat, 15 Jul 2023 04:21:56 +0000
Message-ID: <243294.c1636655961@nixpkgs.nixlore.dev>
In-Reply-To: <243294@nixpkgs.nixlore.dev>
References: <243294@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/243294#issuecomment-1636655961
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@thelabcat haha, sorry for bombarding you with a ton of output, nix at first can be very overwhelming.

I was just trying to reproduce the issue using information you've provided

from output of nix-info -m
```
23.05.1935.98da3dd0de6
```

I then checked out commit `98da3dd0de6`
and then ran ( dont worry much about what the command is )
```
nix-shell -I nixpkgs=. -p '(pkgs.python3Full.withPackages(ps: with ps; [ pydub pygame pyautogui openai ]))'
```

can you try in your shell ?

```
nix-shell -p '(pkgs.python3Full.withPackages(ps: with ps; [ pydub pygame pyautogui openai ]))'
```
