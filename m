From: "raboof" <raboof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nextcloud-client: segfault on initial startup
Date: Wed, 01 Sep 2021 08:34:03 +0000
Message-ID: <121594.c910065067@nixpkgs.nixlore.dev>
In-Reply-To: <121594@nixpkgs.nixlore.dev>
References: <121594@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/121594#issuecomment-910065067
X-GitHub-Login: raboof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'm pretty confident the latter has been fixed (though I haven't double-checked after the release), but the former might still be there.

I can now confirm the multi-monitor bug is indeed fixed on 3.3.0. 

> I faced such a crash now with 3.3.2 and I only had to delete `~/.cache/Nextcloud` and `~/.local/share/Nextcloud` - No need to delete `~/.config/Nextcloud`. Thanks all for the investigation!
> 
> Let's not close this issue for a while so it will be visible for others in the near future.

I'm OK with keeping this issue for the other problem (that can be worked around by deleting `~/.cache/Nextcloud` and `~/.local/share/Nextcloud`), updated the title to be more generic again :). I guess the next step in diagnosing is getting logs from `.config/Nextcloud/logs` and perhaps a gdb backtrace of the crash?

(I'm not using 3.3.2 yet myself due to https://github.com/nextcloud/desktop/issues/3722)
