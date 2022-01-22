From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] rure: init at 0.2.1; jacinda: init at 0.2.0.0
Date: Sat, 22 Jan 2022 20:41:53 +0000
Message-ID: <156055.c1019354599@nixpkgs.nixlore.dev>
In-Reply-To: <156055@nixpkgs.nixlore.dev>
References: <156055@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/156055#issuecomment-1019354599
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>  I’m guessing cross-compilation will hate this?

Cross-compiling rure works, it seems; jacinda probably works, but I haven't checked, as I'm not too keen on compiling GHC 9.2.1 on my laptop right now.

> Maybe we can use the update script for multiple rust packages?

I think it should be easy to adapt, but I don't think we package many crates directly in this fashion, so not sure if generalizing is worth it.
