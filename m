From: "ratsclub" <ratsclub@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] quick-lint-js: init at 2.1.9
Date: Tue, 15 Feb 2022 11:52:07 +0000
Message-ID: <160081.rc806749737@nixpkgs.nixlore.dev>
In-Reply-To: <160081.rc806632690@nixpkgs.nixlore.dev>
References: <160081@nixpkgs.nixlore.dev> <160081.rc806632690@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/160081#discussion_r806749737
X-GitHub-Login: ratsclub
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

Hmm, to be honest, I haven't seen a package use GPG signature :thinking:
