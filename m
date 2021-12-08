From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: GDM failing to start on boot: white screen, "Please contact a system administrator"
Date: Wed, 08 Dec 2021 18:59:02 +0000
Message-ID: <149539.c989104705@nixpkgs.nixlore.dev>
In-Reply-To: <149539@nixpkgs.nixlore.dev>
References: <149539@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/149539#issuecomment-989104705
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks. I can also confirm that, reverted for now.

That the tests cannot reproduce it is weird. And also since `environment.sessionVariables` should be merged into `environment.variables`:

https://github.com/NixOS/nixpkgs/blob/bcb4b714bdddec94d88ff974f242cdb3f3308dac/nixos/modules/config/shells-environment.nix#L172

cc @ncfavier
