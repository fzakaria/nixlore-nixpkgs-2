From: "FossPrime" <FossPrime@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: HiDPI support in Steam
Date: Tue, 16 May 2023 13:18:39 +0000
Message-ID: <133715.c1549662654@nixpkgs.nixlore.dev>
In-Reply-To: <133715@nixpkgs.nixlore.dev>
References: <133715@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/133715#issuecomment-1549662654
X-GitHub-Login: FossPrime
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This was fixed in the latest Steam Beta Client... Just go to Settings -> Account -> Client Beta Participation -> Steam Beta Client and reboot.

To undo it in the new client, go to Settings -> Interface ...

They brought back GDK_SCALE env variable support, so make sure to remove that if you used it as a workaround. Worth mentioning, you can now override with a cli param `steam  -forcedesktopscaling 2`
