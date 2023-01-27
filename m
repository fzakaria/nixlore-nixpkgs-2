From: "fehrenbach" <fehrenbach@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] frink: init at 2023-01-05
Date: Fri, 27 Jan 2023 13:38:08 +0000
Message-ID: <212801.rc1088970838@nixpkgs.nixlore.dev>
In-Reply-To: <212801.rc1088505054@nixpkgs.nixlore.dev>
References: <212801@nixpkgs.nixlore.dev> <212801.rc1088505054@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/212801#discussion_r1088970838
X-GitHub-Login: fehrenbach
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/frink/default.nix b/pkgs/development/tools/frink/default.nix
> @@ -0,0 +1,35 @@
> +{ pkgs }:
> +with pkgs;

I suspect you mean "lazy" rather than "sluggish".

I don't quite understand what you mean by "detail your inputs", though. Can you please elaborate?
