From: "richardlarocque" <richardlarocque@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vouch-proxy: init at 0.23.1
Date: Mon, 05 Apr 2021 17:57:53 +0000
Message-ID: <118615.c813538459@nixpkgs.nixlore.dev>
In-Reply-To: <118615@nixpkgs.nixlore.dev>
References: <118615@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118615#issuecomment-813538459
X-GitHub-Login: richardlarocque
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[vouch-module.nix.txt](https://github.com/NixOS/nixpkgs/files/6259739/vouch-module.nix.txt)

Related: I built a rudimentary NixOS module for vouch-proxy, too.  I don't recommend using it as is.  A better module would abstract away the details of vouch-proxy's YAML configs.  A much better module would provide more help in configuring nginx to work with it.  

Once again, this is a code drop without promise or maintenance of improvement.  I'm sorry I couldn't offer more, and I hope it's better than nothing.
