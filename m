From: "Elinvention" <Elinvention@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Seahub fails to start
Date: Tue, 14 Jun 2022 08:16:48 +0000
Message-ID: <173825.c1154865048@nixpkgs.nixlore.dev>
In-Reply-To: <173825@nixpkgs.nixlore.dev>
References: <173825@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/173825#issuecomment-1154865048
X-GitHub-Login: Elinvention
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can reproduce this issue. It looks like an error with django configuration, but I don't know what to do about it. Probably the issue comes from https://github.com/NixOS/nixpkgs/blob/05eb51e69c993596401d0bc58ceedb5f46de40b4/nixos/modules/services/networking/seafile.nix#L273
