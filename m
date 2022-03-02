From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Ancient bitmap Lucida fonts are included when unfree packages and xserver are enabled
Date: Wed, 02 Mar 2022 16:26:00 +0000
Message-ID: <160740.c1057117780@nixpkgs.nixlore.dev>
In-Reply-To: <160740@nixpkgs.nixlore.dev>
References: <160740@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/160740#issuecomment-1057117780
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think we'd be better off disabling those fonts and waiting for someone to complain. I find it hard to believe that anyone still needs software that has a hard dependency on lucida bitmap. If there is any in Nixpkgs, it should be patched to have lucide in its font path or something.

We could also make our own bitmap "lucida" stub out of a Free bitmap font that actually looks good.
