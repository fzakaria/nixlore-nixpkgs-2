From: "mfsch" <mfsch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] zeroad: 0.0.23b -> 0.0.24b
Date: Mon, 01 Mar 2021 16:13:26 +0000
Message-ID: <114031.c788072858@nixpkgs.nixlore.dev>
In-Reply-To: <114031@nixpkgs.nixlore.dev>
References: <114031@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114031#issuecomment-788072858
X-GitHub-Login: mfsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Also, when I wrote my own derivation for this new Alpha, I had to change `wxGTK` to `wxGTK31` since I got an error that only wxWidgets >= 3.0 was supported, but apparently it is working with v2.8 for you?
> 
> I was able to get the game started. I did not test much further than that. Do you get a compilation error ?

I just saw that this is done in `all-packages.nix`.
