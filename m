From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] confy: init at 0.6.4
Date: Mon, 13 Mar 2023 15:48:27 +0000
Message-ID: <215701.rc1134198540@nixpkgs.nixlore.dev>
In-Reply-To: <215701.patch.cb24745b7f02@nixpkgs.nixlore.dev>
References: <215701@nixpkgs.nixlore.dev> <215701.patch.cb24745b7f02@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/215701#discussion_r1134198540
X-GitHub-Login: SuperSandro2000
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

You need appstream-builder or so? Why? We don't need to build that.
