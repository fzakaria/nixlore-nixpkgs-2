From: "strager" <strager@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] quick-lint-js: init at 2.1.9
Date: Tue, 15 Feb 2022 09:38:00 +0000
Message-ID: <160081.rc806632690@nixpkgs.nixlore.dev>
In-Reply-To: <160081.patch.fe1bcec6028e@nixpkgs.nixlore.dev>
References: <160081@nixpkgs.nixlore.dev> <160081.patch.fe1bcec6028e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/160081#discussion_r806632690
X-GitHub-Login: strager
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/quick-lint-js/default.nix b/pkgs/development/tools/quick-lint-js/default.nix
> @@ -0,0 +1,26 @@
> [...]
> +  version = "2.1.0";
> +
> +  src = fetchFromGitHub {
> +    owner = "quick-lint";
> +    repo = "quick-lint-js";
> +    rev = "${version}";
> +    sha256 = "sha256-F21eli4HdLw3RComvocwBrcGfruIjO23E6+7a4+6vbs=";
> +  };

I don't know whether tarballs or GitHub is preferred in Nixpkgs. If tarballs are preferred, you can use the official release tarball with its accompanying GPG signature: https://c.quick-lint-js.com/releases/2.1.0/source/quick-lint-js-2.1.0.tar.gz and https://c.quick-lint-js.com/releases/2.1.0/source/quick-lint-js-2.1.0.tar.gz.asc
