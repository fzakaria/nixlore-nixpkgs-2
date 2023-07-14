From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Cannot install Python3Full OpenAI module
Date: Fri, 14 Jul 2023 11:10:52 +0000
Message-ID: <243294.c1635705866@nixpkgs.nixlore.dev>
In-Reply-To: <243294@nixpkgs.nixlore.dev>
References: <243294@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/243294#issuecomment-1635705866
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

ok, i made slight error, I've used ./result from previously trying to build openai so maybe this is not going to help

are you able to build using nixpkgs from git ?
```
:b (pkgs.python3Full.withPackages(ps: with ps; [ pydub pygame pyautogui openai ]))
```
