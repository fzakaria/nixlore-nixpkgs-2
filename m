From: "matthew-salerno" <matthew-salerno@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] Add NordVPN Package and Module
Date: Sun, 26 Feb 2023 18:46:51 +0000
Message-ID: <132082.c1445433438@nixpkgs.nixlore.dev>
In-Reply-To: <132082@nixpkgs.nixlore.dev>
References: <132082@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/132082#issuecomment-1445433438
X-GitHub-Login: matthew-salerno
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Not quite the next weekend but I rejiggered my old implementation to make a service for the wgnord package which is merged. This only works with lynx. It's not very clean and uses a lot of systemd startup services to make sure there's folders in the right place.
If anyone knows a better solution please let me know. But as a holdover until proper support this should work. I use both stable and unstable nixpkgs. For your own use you'll have to figure out a similar hack or use unstable and change the file accordingly.
[nordvpn.nix.txt](https://github.com/NixOS/nixpkgs/files/10834445/nordvpn.nix.txt)
