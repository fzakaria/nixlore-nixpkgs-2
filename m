From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Seafile WebDAV extension (dependencies, package, and integration to seafile service)
Date: Sat, 06 Aug 2022 21:57:02 +0000
Message-ID: <171878.rc939579271@nixpkgs.nixlore.dev>
In-Reply-To: <171878.patch.45ed435306d8@nixpkgs.nixlore.dev>
References: <171878@nixpkgs.nixlore.dev> <171878.patch.45ed435306d8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/171878#discussion_r939579271
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/seafobj/default.nix b/pkgs/development/python-modules/seafobj/default.nix
> @@ -0,0 +1,46 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "haiwen";
> +    repo = "seafobj";
> +    rev = "v8.0.8-server";
> +    sha256 = "0jwgbx083mwwh18x7450igq748bbld9s7zgibwv1cxwrrny1aari";
> +  };
> +
> +  dontBuild = true;

Please add a comment justifying this.
