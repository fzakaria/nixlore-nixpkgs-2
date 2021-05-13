From: "lycheese" <lycheese@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nextcloud-client: segfault on initial startup
Date: Thu, 13 May 2021 21:30:11 +0000
Message-ID: <121594.c840846648@nixpkgs.nixlore.dev>
In-Reply-To: <121594@nixpkgs.nixlore.dev>
References: <121594@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/121594#issuecomment-840846648
X-GitHub-Login: lycheese
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Possibly a duplicate of #119029
> 
> Good link, indeed possible, though for me deleting `~/.cache/Nextcloud`, `~/.config/Nextcloud` and `~/.local/share/Nextcloud` did not help.

Are you using the default Nextcloud directory name and tried moving the dir out of the way? (I remember having a problem with that as well…)
I am currently running Nextcloud 3.2.0 under NixOS on two machines and it is working fine, though after updating today I had to delete `$HOME/.cache/Nextcloud` again.
