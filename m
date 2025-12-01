From: "ApprenticeofEnder" <ApprenticeofEnder@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: 1password op commandline no longer works since desktop app integration was introduced
Date: Mon, 01 Dec 2025 15:34:10 +0000
Message-ID: <258139.c3597229779@nixpkgs.nixlore.dev>
In-Reply-To: <258139@nixpkgs.nixlore.dev>
References: <258139@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/258139#issuecomment-3597229779
X-GitHub-Login: ApprenticeofEnder
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Enabling "Show 1Password Developer Experience" together with its subitem "Record and display activity" worked for me. I hope it works for you, although I wish for my sanity that it doesn't, because I've spent far too long troubleshooting this issue for it to have been caused by a seemingly unrelated toggle.
> 
> For the record, I am using the NixOS module, but not the `ozone-platform` workaround from [@vinylen](https://github.com/vinylen)

On anything Home Manager, I'm definitely getting the sense that it's the Polkit thing, at least for the GUI. Though, I think I recall reading in another repo that there was a workaround overlay somewhere.

EDIT: Found it: https://github.com/nix-community/home-manager/issues/3997
