From: "dasJ" <dasJ@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: OpenLDAP regression, ppolicy overlay missing in 22.05
Date: Mon, 06 Jun 2022 17:42:49 +0000
Message-ID: <176578.c1147712170@nixpkgs.nixlore.dev>
In-Reply-To: <176578@nixpkgs.nixlore.dev>
References: <176578@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/176578#issuecomment-1147712170
X-GitHub-Login: dasJ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`nix-shell -p '(openldap.overrideAttrs (oA: { configureFlags = oA.configureFlags ++ [ "--enable-ppolicy" ]; doCheck = false; })).out'` doesn't add the schema either
