From: "ryantm" <ryantm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ferdi: init at 5.5.0; franz: 5.4.1 -> 5.5.0
Date: Wed, 08 Jul 2020 04:44:12 +0000
Message-ID: <92155.rc451279558@nixpkgs.nixlore.dev>
In-Reply-To: <92155.r444408851@nixpkgs.nixlore.dev>
References: <92155@nixpkgs.nixlore.dev> <92155.r444408851@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/92155#discussion_r451279558
X-GitHub-Login: ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/franz/default.nix b/pkgs/build-support/franz/default.nix
> @@ -0,0 +1,89 @@
> +{ stdenv

I think `pkgs/build-support` is only for more generally useful builders. I think it would be better to put this at  `pkgs/applications/networking/instant-messengers/franz/generic.nix`.
