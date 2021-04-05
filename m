From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] md2gemini: init at 1.8.1
Date: Mon, 05 Apr 2021 04:59:05 +0000
Message-ID: <117917.rc606918979@nixpkgs.nixlore.dev>
In-Reply-To: <117917.patch.403481caf973@nixpkgs.nixlore.dev>
References: <117917@nixpkgs.nixlore.dev> <117917.patch.403481caf973@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117917#discussion_r606918979
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/mistune/common.nix b/pkgs/development/python-modules/mistune/common.nix
> @@ -0,0 +1,18 @@
> [...]
> +    inherit pname version sha256;
> +  };
> +
> +  buildInputs = [ nose ];
> +
> +  meta = with lib; {
> +    description = "The fastest markdown parser in pure Python";
> +    homepage = "https://github.com/lepture/mistune";

Missing maintainer.
