From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ligo: 0.55.0 -> 0.58.0
Date: Fri, 09 Dec 2022 15:53:37 +0000
Message-ID: <205005.c1344471900@nixpkgs.nixlore.dev>
In-Reply-To: <205005@nixpkgs.nixlore.dev>
References: <205005@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/205005#issuecomment-1344471900
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> So should `platforms = [ "x86_64-linux" "aarch64-darwin" ];` be a good change?

I assume this is easily fixable so I would suggest to mark it broken for that platform instead.



> The failure on `x86_64-darwin` is actually in `ocamlPackages.class_group_vdf`, should that be marked broken instead?

yes, please
