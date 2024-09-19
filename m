From: "yash-garg" <yash-garg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: Paisa
Date: Thu, 19 Sep 2024 07:36:11 +0000
Message-ID: <256801.c2360216221@nixpkgs.nixlore.dev>
In-Reply-To: <256801@nixpkgs.nixlore.dev>
References: <256801@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/256801#issuecomment-2360216221
X-GitHub-Login: yash-garg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I tried packaging this, but the dev has overridden quite a lot of node stuff, and my nix-fu isn't strong enough to decipher it.
> 
> I also tried to create a service in my own system flake, but apparently my nix skills are so bad I'm not even able to use the package from its flake.
> 
> I could, however, clone the repo and run the server via cli. It works very well, and I can create a gist for the same, if someone can point me how to use a package from another flake without overlay. My attempts on following usual flake guides haven't been successful.

I've added a systemd service in my [config](https://github.com/Yash-Garg/dotfiles/commit/330e563867242cc0d646e93937a916343eebd26d) for this, seems to work fine.
