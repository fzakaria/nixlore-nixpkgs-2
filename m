From: "Mindavi" <Mindavi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pharo: old -> 10.0.5
Date: Tue, 20 Jun 2023 20:44:06 +0000
Message-ID: <237892.rc1235807903@nixpkgs.nixlore.dev>
In-Reply-To: <237892.patch.e85228766cff@nixpkgs.nixlore.dev>
References: <237892@nixpkgs.nixlore.dev> <237892.patch.e85228766cff@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/237892#discussion_r1235807903
X-GitHub-Login: Mindavi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/pharo/default.nix b/pkgs/development/pharo/default.nix
> @@ -0,0 +1,100 @@
> [...]
> +    homepage = "https://pharo.org";
> +    longDescription = ''
> +      Pharo's goal is to deliver a clean, innovative, free open-source
> +      Smalltalk-inspired environment. By providing a stable and small core
> +      system, excellent dev tools, and maintained releases, Pharo is an
> +      attractive platform to build and deploy mission critical applications.
> +
> +      This package provides the executable VM. You should probably not care

Is this part of the description relevant? Also, bug reports should go to the maintainer first before going upstream :)
