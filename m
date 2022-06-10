From: "RobbieGM" <RobbieGM@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ~~Blacklisted kernel modules~~ hardened kernel causes mouse to not function
Date: Fri, 10 Jun 2022 22:21:38 +0000
Message-ID: <177115.c1152775952@nixpkgs.nixlore.dev>
In-Reply-To: <177115@nixpkgs.nixlore.dev>
References: <177115@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/177115#issuecomment-1152775952
X-GitHub-Login: RobbieGM
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I take it back; those kernel module blacklists weren't actually the culprit. It was the hardened kernel causing the mouse to not function, but only *sometimes*. Also the hardened kernel causes VS code to not launch, and instead generate a "core.2837" (or some other 4 numbers afterwards) file in the directory you tried to launch it from. This file looks like an executable (starts with ^@ELF), but it's not actually executable.
