From: "dit7ya" <dit7ya@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] ferretdb: init at 0.5.2
Date: Wed, 31 Aug 2022 15:00:21 +0000
Message-ID: <188584.rc959697386@nixpkgs.nixlore.dev>
In-Reply-To: <188584.rc959667468@nixpkgs.nixlore.dev>
References: <188584@nixpkgs.nixlore.dev> <188584.rc959667468@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/188584#discussion_r959697386
X-GitHub-Login: dit7ya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/nosql/ferretdb/default.nix b/pkgs/servers/nosql/ferretdb/default.nix
> @@ -0,0 +1,36 @@
> +{ lib
> +, buildGoModule
> +, fetchFromGitHub
> +, git
> +, tree

You are right :thinking: it is leftover from debugging.
