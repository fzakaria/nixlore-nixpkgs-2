From: "jhvst" <jhvst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: makeInitrdNG: malformed squashfs images when filesize exceeds 2GB
Date: Fri, 06 Sep 2024 01:23:24 +0000
Message-ID: <203593.c2332998970@nixpkgs.nixlore.dev>
In-Reply-To: <203593@nixpkgs.nixlore.dev>
References: <203593@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/203593#issuecomment-2332998970
X-GitHub-Login: jhvst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It seems that this issue has now resolved itself -- initrds over 2GB boot fine. Thanks to everyone who shared their comments. This has been tested both on kexec and via ipxe netboot.
