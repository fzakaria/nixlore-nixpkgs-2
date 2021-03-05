From: "xaverdh" <xaverdh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/systemd-boot: open temporary file in binary mode to avoid ecoding issues
Date: Fri, 05 Mar 2021 07:45:42 +0000
Message-ID: <114582.c791227358@nixpkgs.nixlore.dev>
In-Reply-To: <114582@nixpkgs.nixlore.dev>
References: <114582@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114582#issuecomment-791227358
X-GitHub-Login: xaverdh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Will close this until I find the time to work on real solution. Likely something like filtering out the offending bytes (that `vfat` will not accept) and appending some base64-like block for disambiguation, but we need to also be careful not to hit any length limits on filenames..
If somebody wants to implement it before I get to it, feel free!
