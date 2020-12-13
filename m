From: "hmenke" <hmenke@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Using ZFS in combination with suspend to disk may cause filesystem corruption
Date: Sun, 13 Dec 2020 16:39:06 +0000
Message-ID: <106093.c744034118@nixpkgs.nixlore.dev>
In-Reply-To: <106093@nixpkgs.nixlore.dev>
References: <106093@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/106093#issuecomment-744034118
X-GitHub-Login: hmenke
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Do you suspend to disk with a zvol swap?  Because I'm running with root on ZFS on my laptop and I have never encountered problems with suspend to disk, but I'm also using a separate regular swap partition.
