From: "tebowy" <tebowy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: evolution-ews: Adding accounts doesn't work
Date: Tue, 25 Oct 2022 17:51:31 +0000
Message-ID: <190887.c1290936800@nixpkgs.nixlore.dev>
In-Reply-To: <190887@nixpkgs.nixlore.dev>
References: <190887@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/190887#issuecomment-1290936800
X-GitHub-Login: tebowy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I get the same symptoms.
>What DE do you use ? 


Gnome 43

>Can you look at logs in journalctl --user ?

Nothing seems relevant

>Can you try enabling programs.dconf.enable ? 

Implicitly by gnome.

>Can you check that you have a keyring defined in seahorse ?

Which one, for login passwords? Yes

>Can you double check that you don't have evolution installed twice (with a second copy in environment.systemPackages, in nix-env -q or in home-manager) ?

If you use one of those instead of `programs.evolution.enable` then EWS plugin will not even activate. That's a No for the answer.

>An old bug which is supposed to be fixed upstream causes webkit to display blank pages, and OAuth does rely on webkit to log you in, so can you try setting this option:

No webkit window is ever displayed, blank or not.
