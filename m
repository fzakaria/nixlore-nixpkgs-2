From: "raboof" <raboof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nextcloud-client: segfault on initial startup
Date: Mon, 07 Jun 2021 06:52:03 +0000
Message-ID: <121594.c855643013@nixpkgs.nixlore.dev>
In-Reply-To: <121594@nixpkgs.nixlore.dev>
References: <121594@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/121594#issuecomment-855643013
X-GitHub-Login: raboof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @raboof was this fixed for you with 3.2.2? I'm facing a similar issue, but I didn't have time to check it with gdb so far.

I *suspect* there were 2 problems: one that went away when I deleted `~/.cache/Nextcloud`, `~/.config/Nextcloud` and `~/.local/share/Nextcloud`, and one that was fixed in nextcloud/desktop#3252 .

I'm pretty confident the latter has been fixed (though I haven't double-checked after the release), but the former might still be there.
