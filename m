From: "dsg22" <dsg22@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Mounting NFS volumes stopped working
Date: Tue, 19 Sep 2023 18:31:03 +0000
Message-ID: <255803.c1726276672@nixpkgs.nixlore.dev>
In-Reply-To: <255803@nixpkgs.nixlore.dev>
References: <255803@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/255803#issuecomment-1726276672
X-GitHub-Login: dsg22
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I hit this as well, hoping it gets fixed promptly.

For now I've worked around it by using an older stable kernel on affected clients:
`boot.kernelPackages = pkgs.linuxPackages_5_15;`
