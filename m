From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] init: devshell for hands-on onboarding
Date: Tue, 20 Apr 2021 18:19:10 +0000
Message-ID: <119966.rc616933046@nixpkgs.nixlore.dev>
In-Reply-To: <119966.patch.4c244841ff0d@nixpkgs.nixlore.dev>
References: <119966@nixpkgs.nixlore.dev> <119966.patch.4c244841ff0d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119966#discussion_r616933046
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/shell.nix b/shell.nix
> @@ -0,0 +1,17 @@
> +{ system ? builtins.currentSystem }:

Is this file supposed to only use builtins?
