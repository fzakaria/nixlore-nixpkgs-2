From: "Enzime" <Enzime@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] netboot: Support cmdline variable from netboot.xyz
Date: Tue, 11 Jan 2022 20:35:38 +0000
Message-ID: <150360.c1010339290@nixpkgs.nixlore.dev>
In-Reply-To: <150360@nixpkgs.nixlore.dev>
References: <150360@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/150360#issuecomment-1010339290
X-GitHub-Login: Enzime
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

After thinking about it, I think just having `cmdline` be separate is better, that way you'll always get the kernel params you compiled with unless you explicitly override it in `cmdline`, otherwise you would have to retype all your kernel params in `cmdline` if you ever set it.
