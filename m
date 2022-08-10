From: "flyx" <flyx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Seafile WebDAV extension (dependencies, package, and integration to seafile service)
Date: Wed, 10 Aug 2022 20:13:40 +0000
Message-ID: <171878.rc942866137@nixpkgs.nixlore.dev>
In-Reply-To: <171878.rc941722926@nixpkgs.nixlore.dev>
References: <171878@nixpkgs.nixlore.dev> <171878.rc941722926@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/171878#discussion_r942866137
X-GitHub-Login: flyx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/seafdav/default.nix b/pkgs/applications/networking/seafdav/default.nix
> @@ -0,0 +1,54 @@
> +{ lib
> +, fetchFromGitHub
> +, python3
> +, makeWrapper
> +}:
> +python3.pkgs.buildPythonApplication rec {
> +  pname = "seafdav";
> +  version = "8.0.8";

Yes now that the other packages have been updated this should be too. I pushed the `9.0.7` version.
