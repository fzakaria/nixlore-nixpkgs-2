From: "Majiir" <Majiir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] streamdeck-ui: init at 2.0.4
Date: Sat, 16 Jul 2022 01:54:41 +0000
Message-ID: <177240.rc922604879@nixpkgs.nixlore.dev>
In-Reply-To: <177240.rc917057433@nixpkgs.nixlore.dev>
References: <177240@nixpkgs.nixlore.dev> <177240.rc917057433@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/177240#discussion_r922604879
X-GitHub-Login: Majiir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/xlib/default.nix b/pkgs/development/python-modules/xlib/default.nix
> @@ -22,6 +22,10 @@ buildPythonPackage rec {
>      sha256 = "155p9xhsk01z9vdml74h07svlqy6gljnx9c6qbydcr14lwghwn06";
>    };
>  
> +  patches = [
> +    ./fix-no-protocol-specified.patch

Submitted upstream in https://github.com/python-xlib/python-xlib/pull/230.
