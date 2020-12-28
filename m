From: "mroi" <mroi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] glibc: fix Darwin cross compilation for 2.32
Date: Mon, 28 Dec 2020 19:39:36 +0000
Message-ID: <107744.c751840583@nixpkgs.nixlore.dev>
In-Reply-To: <107744@nixpkgs.nixlore.dev>
References: <107744@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107744#issuecomment-751840583
X-GitHub-Login: mroi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This should work (with adjustments, but I guess you can figure that out):
https://gist.github.com/mroi/de2adc196e5926ab6dae936042ae4b61

I am using this old kernel version, because I am working to get [linuxkit-nix](https://github.com/nix-community/linuxkit-nix) running and move forward from the last state there in baby steps. I would hope newer versions work as well.
