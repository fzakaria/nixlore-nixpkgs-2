From: "figsoda" <figsoda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] typst: init at 22-03-21-2
Date: Wed, 22 Mar 2023 12:43:52 +0000
Message-ID: <222437.rc1144750738@nixpkgs.nixlore.dev>
In-Reply-To: <222437.rc1144647504@nixpkgs.nixlore.dev>
References: <222437@nixpkgs.nixlore.dev> <222437.rc1144647504@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222437#discussion_r1144750738
X-GitHub-Login: figsoda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/typesetting/typst/default.nix b/pkgs/tools/typesetting/typst/default.nix
> @@ -0,0 +1,53 @@
> [...]
> +  version = "unstable-2023-03-21";
> +
> +  src = fetchFromGitHub {
> +    owner = "typst";
> +    repo = "typst";
> +    rev = "9fc432a41d9970dfff360fec225a926b5ab8f2ab";
> +    hash = "sha256-fHKBPmq0YNNElnT6eM8zFFhrvRFReqcuqF8B5tCzaso=";
> +  };

didn't realize they were releases, fixed it
