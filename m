From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.qutip: init at 4.6.2
Date: Mon, 01 Nov 2021 14:37:51 +0000
Message-ID: <144102.rc740262300@nixpkgs.nixlore.dev>
In-Reply-To: <144102.rc740242825@nixpkgs.nixlore.dev>
References: <144102@nixpkgs.nixlore.dev> <144102.rc740242825@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144102#discussion_r740262300
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/qutip/default.nix b/pkgs/development/python-modules/qutip/default.nix
> @@ -0,0 +1,57 @@
> +{ lib, fetchFromGitHub, python3Packages }:

> Passing the entire python package set as dependencies make the override mechanism more difficult to use, e.g. you can't simpy

Not only that but it breaks splicing and is strictly forbidden.
