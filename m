From: "linsui" <linsui@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] safeeyes: fix double wrap
Date: Fri, 12 Aug 2022 14:15:57 +0000
Message-ID: <182329.rc944509964@nixpkgs.nixlore.dev>
In-Reply-To: <182329.rc944482180@nixpkgs.nixlore.dev>
References: <182329@nixpkgs.nixlore.dev> <182329.rc944482180@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182329#discussion_r944509964
X-GitHub-Login: linsui
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/safeeyes/default.nix b/pkgs/applications/misc/safeeyes/default.nix
> @@ -16,59 +29,55 @@ in buildPythonApplication rec {
>    buildInputs = [
>      gtk3
>      gobject-introspection

I tried that but there is no difference.
