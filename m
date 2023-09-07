From: "aidalgol" <aidalgol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Heroic white screens seconds after launch
Date: Thu, 07 Sep 2023 19:01:48 +0000
Message-ID: <253887.c1710635810@nixpkgs.nixlore.dev>
In-Reply-To: <253887@nixpkgs.nixlore.dev>
References: <253887@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/253887#issuecomment-1710635810
X-GitHub-Login: aidalgol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Could you please run `heroic` in a terminal (in the environment where the issue occurs) and paste the output in a comment, in a [collapsed section](https://docs.github.com/en/get-started/writing-on-github/working-with-advanced-formatting/organizing-information-with-collapsed-sections#creating-a-collapsed-section).

I also have a few questions,
1. Do you get those same errors when you run `heroic` from the terminal?
2. Is this X11 KDE, or Wayland KDE?
3. What is your GPU, and which drivers are you using?

> I am thinking of adding a `heroic-bin` package so that any user facing this or similar issues can use pre-built binaries as a instant solution than waiting for existing nix expressions to be fixed.

I don't think we should do this.  If a user wants to run pre-built binaries from upstream, there are straightforward ways to do so.  Since Heroic ships an AppImage, you can use [`appimage-run`](https://search.nixos.org/packages?query=appimage-run).
