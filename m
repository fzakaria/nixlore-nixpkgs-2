From: "Mathnerd314" <Mathnerd314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: noto-fonts-cjk: does not display correctly since #166600
Date: Sat, 07 May 2022 18:52:17 +0000
Message-ID: <171976.c1120263891@nixpkgs.nixlore.dev>
In-Reply-To: <171976@nixpkgs.nixlore.dev>
References: <171976@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/171976#issuecomment-1120263891
X-GitHub-Login: Mathnerd314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Alright, confirmed with a [hacky script](https://gist.github.com/Mathnerd314/39e5cac86adfdb7b1c244b3049409256)
![image](https://user-images.githubusercontent.com/322214/167267681-d8a881cc-df6a-4830-9932-7ba3527ffe8e.png)
It seems like discord is using the system harfbuzz, so that isn't the issue. Not sure if there is an easy fix.
