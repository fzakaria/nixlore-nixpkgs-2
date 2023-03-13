From: "michaelgrahamevans" <michaelgrahamevans@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] confy: init at 0.6.4
Date: Mon, 13 Mar 2023 18:26:01 +0000
Message-ID: <215701.rc1134458623@nixpkgs.nixlore.dev>
In-Reply-To: <215701.rc1134198540@nixpkgs.nixlore.dev>
References: <215701@nixpkgs.nixlore.dev> <215701.rc1134198540@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/215701#discussion_r1134458623
X-GitHub-Login: michaelgrahamevans
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/confy/default.nix b/pkgs/applications/misc/confy/default.nix
> @@ -0,0 +1,58 @@
> [...]
> +
> +  src = fetchurl {
> +    url = "https://git.sr.ht/~fabrixxm/confy/archive/${version}.tar.gz";
> +    sha256 = "0v74pdyihj7r9gb3k2rkvbphan27ajlvycscd8xzrnsv74lcmbpm";
> +  };
> +
> +  nativeBuildInputs = [
> +    appstream-glib.dev

Meson looks for the `appstream-util` program, but I removed this dependency and it still builds. Thanks
