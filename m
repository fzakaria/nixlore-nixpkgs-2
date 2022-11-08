From: "mankyKitty" <mankyKitty@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: update_installed_exts.sh: Script also includes extensions installed from nixpkgs directly
Date: Tue, 08 Nov 2022 17:38:47 +0000
Message-ID: <199896.c1307592376@nixpkgs.nixlore.dev>
In-Reply-To: <199896@nixpkgs.nixlore.dev>
References: <199896@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/199896#issuecomment-1307592376
X-GitHub-Login: mankyKitty
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That's a definite limitation and one I solved locally using weak hack. If' I'm able to work out how to query for the packages under that path then it _shouldn't_ be too difficult a change to make. (famous last words) ... This might push things over the edge into something that shouldn't use bash. *ahem*
