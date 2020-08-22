From: "turboMaCk" <turboMaCk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/services.imwheel: sleep 3s before restarting
Date: Sat, 22 Aug 2020 14:41:00 +0000
Message-ID: <95986.c678649113@nixpkgs.nixlore.dev>
In-Reply-To: <95986@nixpkgs.nixlore.dev>
References: <95986@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95986#issuecomment-678649113
X-GitHub-Login: turboMaCk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not much happy about this either. It always feels deeply wrong to fix synchronization issues with sleep. The only reason why I was brave enough to open this PR was that I've seen `redshift` service uses this as well.

Yes the package is old as hell. I'm not a maintainer of the package itself. That's being said I also used it several years ago on Arch (https://wiki.archlinux.org/index.php/IMWheel). I'm not really sure about alternatives but we can definitely look into it. Anyway in case we would find something neater I would still be in favor of merging this fix for folks out there and then adding some deprecation notice with recommendation of switching to alternative.
