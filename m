From: "blaggacao" <blaggacao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] init: devshell for hands-on onboarding
Date: Tue, 20 Apr 2021 18:52:13 +0000
Message-ID: <119966.rc616953505@nixpkgs.nixlore.dev>
In-Reply-To: <119966.rc616933046@nixpkgs.nixlore.dev>
References: <119966@nixpkgs.nixlore.dev> <119966.rc616933046@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119966#discussion_r616953505
X-GitHub-Login: blaggacao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/shell.nix b/shell.nix
> @@ -0,0 +1,17 @@
> +{ system ? builtins.currentSystem }:

Yes, it shall have no other dependency.

I'd rather avoid public interfaces, where we can. Everything needed will be conveniently contained within `devshell` and `nixpkgs`.
