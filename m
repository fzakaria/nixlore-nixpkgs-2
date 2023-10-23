From: "wcarlsen" <wcarlsen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: granted wrapper script throws return error
Date: Mon, 23 Oct 2023 12:04:20 +0000
Message-ID: <258867.c1775043681@nixpkgs.nixlore.dev>
In-Reply-To: <258867@nixpkgs.nixlore.dev>
References: <258867@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/258867#issuecomment-1775043681
X-GitHub-Login: wcarlsen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah it is not an error in the package from nixpkgs. But this is due to granted probably can not take into account how internals of nix works for dependency management. A home-manger module maybe should be created to encapsulate the logic better and setting the  GRANTED_ALIAS_CONFIGURED = "true" by default. I would close this one. I will try to make a home-manager module for this.
