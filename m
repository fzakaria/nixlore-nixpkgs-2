From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Generate BLS files when GRUB is enabled
Date: Fri, 21 Aug 2020 17:00:38 +0000
Message-ID: <94038.c678392240@nixpkgs.nixlore.dev>
In-Reply-To: <94038@nixpkgs.nixlore.dev>
References: <94038@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/94038#issuecomment-678392240
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I new about that module but I couldn't find more information: how it works, where is the source and how to install it.
It would be cool because we could reuse the code from the systemd-boot module, thus reducing the complexity of install-grub.pl. Though, for the purpose of better integration with systemd tools, it's enough to generate the entries even if they are non-functional.
