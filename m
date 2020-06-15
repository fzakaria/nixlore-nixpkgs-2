From: "Thra11" <Thra11@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Alegreya
Date: Mon, 15 Jun 2020 14:41:09 +0000
Message-ID: <90245.c644177026@nixpkgs.nixlore.dev>
In-Reply-To: <90245@nixpkgs.nixlore.dev>
References: <90245@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/90245#issuecomment-644177026
X-GitHub-Login: Thra11
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I wonder if we could write a section about packaging fonts in the [manual](https://nixos.org/nixpkgs/manual/index.html). I looked there for guidelines on packaging fonts before copying an existing package. Other questions I would have liked answers to:
* Should font variants be packaged individually or together (common to have serif and sans versions, as in this PR) (Perhaps they should even be grouped by foundry?)
* Where multiple formats are available (e.g. otf, ttf, woff), should we choose a format or package all of them? If the latter, should they all be in a single package? or separated into fontname-ttf, fontname-otf, etc.?
* What should the package name be? Just the font name? fontname-font? fontname-tff?
* Any guidelines on what makes a font a good candidate for inclusion in nixpkgs. Only a tiny percentage of fonts are packaged at the moment, but I assume we don't want to package every font we can find.

I don't have any strong opinions on any of these issues. I just want to be able to follow some guidelines. I think guidelines make new contributors feel more confident, and thus more welcome (when you start a new job, it's nice to be told exactly what to do: you don't want to be left wondering whether you're doing the right thing).
