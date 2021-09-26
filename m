From: "benneti" <benneti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: services.nextcloud.home on different drive than nix store
Date: Sun, 26 Sep 2021 20:13:58 +0000
Message-ID: <139469.c927363518@nixpkgs.nixlore.dev>
In-Reply-To: <139469@nixpkgs.nixlore.dev>
References: <139469@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/139469#issuecomment-927363518
X-GitHub-Login: benneti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Indeed, thank you. 
I guess this is more a problem on my end then, and if you think it is appropriate feel free to close the issue.
after some digging it is probably a more elegant solution to bindmount /home/nextcloud to somewhere else and leave this setting as is.
