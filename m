From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qosmic: init at 1.6.0
Date: Sun, 16 Aug 2020 12:34:46 +0000
Message-ID: <95574.rc471107773@nixpkgs.nixlore.dev>
In-Reply-To: <95574.patch.0e725da522e0@nixpkgs.nixlore.dev>
References: <95574@nixpkgs.nixlore.dev> <95574.patch.0e725da522e0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95574#discussion_r471107773
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/qosmic/default.nix b/pkgs/applications/graphics/qosmic/default.nix
> @@ -0,0 +1,64 @@
> [...]
> +, lib
> +, }:
> +
> +mkDerivation rec {
> +  pname = "qosmic";
> +  version = "1.6.0";
> +
> +  src = #/home/aengelen/dev/qosmic;

This commented out thing should not be committed.
