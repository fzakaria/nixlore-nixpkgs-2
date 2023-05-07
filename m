From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] kbld: init at 0.37.0
Date: Sun, 07 May 2023 17:25:44 +0000
Message-ID: <230187.rc1186887760@nixpkgs.nixlore.dev>
In-Reply-To: <230187.patch.416a7e1404ff@nixpkgs.nixlore.dev>
References: <230187@nixpkgs.nixlore.dev> <230187.patch.416a7e1404ff@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/230187#discussion_r1186887760
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix

Please don't re-order existing attributes.
It's a lost cause at this point :^(

See [RFC 140](https://github.com/NixOS/rfcs/pull/140)
