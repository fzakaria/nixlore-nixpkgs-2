From: "mayjs" <mayjs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nextcloud-client: segfault on initial startup
Date: Thu, 10 Jun 2021 21:23:39 +0000
Message-ID: <121594.c859082653@nixpkgs.nixlore.dev>
In-Reply-To: <121594@nixpkgs.nixlore.dev>
References: <121594@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/121594#issuecomment-859082653
X-GitHub-Login: mayjs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I _suspect_ there were 2 problems: one that went away when I deleted `~/.cache/Nextcloud`, `~/.config/Nextcloud` and `~/.local/share/Nextcloud`, and one that was fixed in [nextcloud/desktop#3252](https://github.com/nextcloud/desktop/issues/3252) .
> 
> I'm pretty confident the latter has been fixed (though I haven't double-checked after the release), but the former might still be there.

Seems like this was the case for me as well. Deleting these directories fixed the issue, which it didn't on the previous version.
