From: "x3rAx" <x3rAx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] linux-router: init at 0.6.2
Date: Thu, 09 Sep 2021 22:57:07 +0000
Message-ID: <137133.rc705770953@nixpkgs.nixlore.dev>
In-Reply-To: <137133.rc705735921@nixpkgs.nixlore.dev>
References: <137133@nixpkgs.nixlore.dev> <137133.rc705735921@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/137133#discussion_r705770953
X-GitHub-Login: x3rAx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/linux-router/default.nix b/pkgs/tools/networking/linux-router/default.nix
> @@ -0,0 +1,89 @@
> +# SOURCE: https://github.com/NixOS/nixpkgs/pull/92787/files
> +
> +{ stdenv, lib, fetchFromGitHub, makeWrapper
> +
> +# Dependencies

I have since merged the sections `Dependencies` and `General dependencies`. Then there is also the section `Wifi hotspot dependencies`. Is this okay or do you think I should complete remove those "headings"?
