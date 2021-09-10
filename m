From: "x3rAx" <x3rAx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] linux-router: init at 0.6.2
Date: Fri, 10 Sep 2021 10:11:14 +0000
Message-ID: <137133.rc706064363@nixpkgs.nixlore.dev>
In-Reply-To: <137133.rc705735921@nixpkgs.nixlore.dev>
References: <137133@nixpkgs.nixlore.dev> <137133.rc705735921@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/137133#discussion_r706064363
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

Okay, I have removed the blank lines.

What do you think about a "no-wifi" version of the package for let's say servers that have no wifi at all? Is it better to make each wifi dependency optional with a `use*` variable and disable them all for the "no-wifi" version or is it better to have a separate `useWifi` variable which disables all of the wifi dependencies at once?
