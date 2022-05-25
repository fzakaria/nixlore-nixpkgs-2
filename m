From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] [Obsoleted] Pantheon: default to mutter 42
Date: Wed, 25 May 2022 19:13:16 +0000
Message-ID: <174279.rc882027271@nixpkgs.nixlore.dev>
In-Reply-To: <174279@nixpkgs.nixlore.dev>
References: <174279@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/174279#discussion_r882027271
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/pantheon/desktop/wingpanel/default.nix b/pkgs/desktops/pantheon/desktop/wingpanel/default.nix
> @@ -27,8 +27,8 @@ stdenv.mkDerivation rec {
>    src = fetchFromGitHub {
>      owner = "elementary";
>      repo = pname;
> -    rev = version;
> -    sha256 = "sha256-WvkQx+9YjKCINpyVg8KjCV0GAb0rJfblSFaO14/4oas=";
> +    rev = "a3c67cfbd4d94f52118f52cbf4dc18802561f85b";

same here
