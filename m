From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mongodb-3_4, mongodb-3_6: drop
Date: Mon, 03 Apr 2023 12:32:51 +0000
Message-ID: <207382.c1494240522@nixpkgs.nixlore.dev>
In-Reply-To: <207382@nixpkgs.nixlore.dev>
References: <207382@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207382#issuecomment-1494240522
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @wegank and @mweinelt I prepared a gist: https://gist.github.com/gador/a740144a6949b1272991cda5e35b8457 for an update of the mongo database. This is tested on 22.11 with migration to the newer mongodb version before update as well as on current master with migration after the update. Maybe you could have a look.
> 
> Should we link it in the release notes? Include it in NixOS? I'm not sure what the best approach would be.
> 
> I also though about an automatic migration in the NixOS service, but I'm afraid this wouldn't be robust.

Awesome, thank you. I do not advise for automatic migrations as you remarked it would not be robust.

@riotbib, the release editor for 23.05 can help you find a way to format those instructions properly in the release notes.
