From: "bryanasdev000" <bryanasdev000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nextcloud-client: 3.1.3 -> 3.2.0
Date: Thu, 22 Apr 2021 09:36:20 +0000
Message-ID: <120051.rc618242847@nixpkgs.nixlore.dev>
In-Reply-To: <120051.rc617510883@nixpkgs.nixlore.dev>
References: <120051@nixpkgs.nixlore.dev> <120051.rc617510883@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120051#discussion_r618242847
X-GitHub-Login: bryanasdev000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/nextcloud-client/default.nix b/pkgs/applications/networking/nextcloud-client/default.nix
> @@ -20,13 +20,13 @@
> [...]
> +  version = "3.2.0";
>  
>    src = fetchFromGitHub {
>      owner = "nextcloud";
>      repo = "desktop";
>      rev = "v${version}";
> -    sha256 = "sha256-8Ql6tOvWOjAvMJA87WlT9TbpnbciBsjDxRuYlMVi/m8=";
> +    sha256 = "1nklsa2lx9ayjp8rk1mycjysqqmnq47djig0wygzna5mycl3ji06";

Just a note, if in any case the version is changed by a bot like ryantm's, the hash returns to the "new" model by default. In the end it doesn't make much difference but it is good to keep in mind.
Another thing, I use unstable Nix so by default it gives me this hash when I update git and I try to build it (my default way to know new hashes lol) I'm not sure if nix-prefetch- * is still using the old model.
