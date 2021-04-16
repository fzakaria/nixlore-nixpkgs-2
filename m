From: "W1M0R" <W1M0R@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pandoc: binary copied to /nix/store and to /bin
Date: Fri, 16 Apr 2021 10:54:06 +0000
Message-ID: <119597.c821093241@nixpkgs.nixlore.dev>
In-Reply-To: <119597@nixpkgs.nixlore.dev>
References: <119597@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/119597#issuecomment-821093241
X-GitHub-Login: W1M0R
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the reply @Profpatsch. I did have a /bin/pandoc, which I then manually removed. 

With a nix-shell:
![nix 1](https://user-images.githubusercontent.com/618853/115014265-64f3d200-9eb2-11eb-9b98-f7d951cb7737.png)

Without a nix-shell:
![nix 2](https://user-images.githubusercontent.com/618853/115014267-6624ff00-9eb2-11eb-87aa-631300200d7d.png)

With a pure nix-shell:
![nix 3](https://user-images.githubusercontent.com/618853/115014271-66bd9580-9eb2-11eb-9f84-bf36bd838a82.png)

I will close this issue, because it looks like it is not related to the pandoc derivation, but more likely with `dockerTools.buildImage` (#94636 ).
