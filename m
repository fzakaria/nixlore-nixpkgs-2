From: "buckley310" <buckley310@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `sssctl` can't find the `memberof` module
Date: Mon, 03 Jan 2022 16:38:00 +0000
Message-ID: <151597.c1004213464@nixpkgs.nixlore.dev>
In-Reply-To: <151597@nixpkgs.nixlore.dev>
References: <151597@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/151597#issuecomment-1004213464
X-GitHub-Login: buckley310
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Do you have any samba fileservers, or are you just looking for machine authentication? Asking since I have found winbind to be easier to get running properly for fileserver machines, but I use SSSD for all other cases, as it's a little bit nicer.
