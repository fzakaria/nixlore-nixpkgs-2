From: "m1cr0man" <m1cr0man@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/modules/security/acme: Issuing multiple certificates fails due to wrong file permissions
Date: Sat, 06 Jun 2020 18:59:09 +0000
Message-ID: <89502.c640103957@nixpkgs.nixlore.dev>
In-Reply-To: <89502@nixpkgs.nixlore.dev>
References: <89502@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/89502#issuecomment-640103957
X-GitHub-Login: m1cr0man
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@flokli I don't think it's worth going that far with the base module. Given how things are set up at the moment, I don't think many people would go much farther than adding user to `acme` group security wise. That said, you could easily add some `setfacl` commands to the `postRun` script if you wanted.
