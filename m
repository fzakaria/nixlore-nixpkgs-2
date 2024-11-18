From: "astrobeastie" <astrobeastie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] prism-model-checker: init at 4.8.1
Date: Mon, 18 Nov 2024 09:50:06 +0000
Message-ID: <237540.rc1846198663@nixpkgs.nixlore.dev>
In-Reply-To: <237540.rc1845237047@nixpkgs.nixlore.dev>
References: <237540@nixpkgs.nixlore.dev> <237540.rc1845237047@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/237540#discussion_r1846198663
X-GitHub-Login: astrobeastie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pr/prism-model-checker/package.nix b/pkgs/by-name/pr/prism-model-checker/package.nix
> @@ -0,0 +1,24 @@
> [...]
> +  lib,
> +  stdenv,
> +  prism-model-checker-unwrapped,
> +  java,
> +  symlinkJoin,
> +  makeWrapper,
> +}:
> +symlinkJoin {

You are right, I don't think I need the classes folder. Regarding the icons, however,  I assume prism expects them to be in that location, so moving them would require patches.
