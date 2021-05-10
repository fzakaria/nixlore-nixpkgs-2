From: "faulesocke" <faulesocke@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: GRUB: Unable to decrypt luks2 partitions
Date: Mon, 10 May 2021 20:00:13 +0000
Message-ID: <122449.c837245213@nixpkgs.nixlore.dev>
In-Reply-To: <122449@nixpkgs.nixlore.dev>
References: <122449@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/122449#issuecomment-837245213
X-GitHub-Login: faulesocke
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh and while reading through the comments of the above AUR link, I noticed:

> No surprises here, but now we know for a for a fact that having the correct grub-install --modules="...." statement AND a correct grub-mkimage script (both adapted for each user's system) are mandatory for successful LUKS2 /boot unlocking!

There are more intersting comments suggesting why we might have a problem in nixpkgs.
