From: "edrex" <edrex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: chromium 111+ builds crashy under sway with output scale != 1
Date: Sat, 08 Apr 2023 19:39:48 +0000
Message-ID: <225277.c1500963481@nixpkgs.nixlore.dev>
In-Reply-To: <225277@nixpkgs.nixlore.dev>
References: <225277@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/225277#issuecomment-1500963481
X-GitHub-Login: edrex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just tested with `startplasma-wayland`, river, and Hyprland, trying to reproduce equivalent conditions as much as possible (esp fractional scaling of my hidpi laptop display to `2.25`) and I can only repro on sway. I do notice that text looks a little blurry on those compositors on the fractional scaling output, while on sway it looks crisp all the time.  :thinking:
