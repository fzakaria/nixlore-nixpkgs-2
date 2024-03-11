From: "jansol" <jansol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Mesa-git
Date: Mon, 11 Mar 2024 15:11:10 +0000
Message-ID: <165636.c1988673564@nixpkgs.nixlore.dev>
In-Reply-To: <165636@nixpkgs.nixlore.dev>
References: <165636@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/165636#issuecomment-1988673564
X-GitHub-Login: jansol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@beh-10257 nixpkgs now has mesa 24.0.2 and it is working perfectly fine for me. That `mesa-git` is a custom modification.

If you really, *really* have to build mesa from git, I suggest you clone nixpkgs locally, change the exact commit & hash there and rebuild your system from that. (note that this will cause *a lot* of rebuilds of other packages)
