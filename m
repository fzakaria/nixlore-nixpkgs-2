From: "datMaffin" <datMaffin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nextcloud-client "Launch on System Startup" links by using a absolute path to the nextcloud-client executable
Date: Wed, 27 Oct 2021 21:11:38 +0000
Message-ID: <141816.c953315438@nixpkgs.nixlore.dev>
In-Reply-To: <141816@nixpkgs.nixlore.dev>
References: <141816@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/141816#issuecomment-953315438
X-GitHub-Login: datMaffin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for your fast response :smile: 

> Hey, yes the current nextcloud-client does in fact work for me. Have you tried deleting `~/.cache/Nextcloud`? that usually fixes the crashing problem, which btw it has been mentioned in plenty of issues in nixpkgs before. https://github.com/NixOS/nixpkgs/issues?q=nextcloud++segfault

Yes, your hunch was right. Deleting the cache of nextcloud did work. Really weird... 

Hmm, if this is recurring, this issue might become more prevalent after this patch is merged because currently nextcloud autostart will effectively stay on the exact version that was used when activating the autostart...
