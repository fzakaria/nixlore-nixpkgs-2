From: "KAction" <KAction@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] md2gemini: init at 1.8.1
Date: Mon, 05 Apr 2021 12:29:15 +0000
Message-ID: <117917.rc607063081@nixpkgs.nixlore.dev>
In-Reply-To: <117917.rc606919014@nixpkgs.nixlore.dev>
References: <117917@nixpkgs.nixlore.dev> <117917.rc606919014@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117917#discussion_r607063081
X-GitHub-Login: KAction
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/mistune/common.nix b/pkgs/development/python-modules/mistune/common.nix
> @@ -0,0 +1,18 @@
> [...]
> +  inherit version;
> +  pname = "mistune";
> +
> +  src = fetchPypi {
> +    inherit pname version sha256;
> +  };
> +
> +  buildInputs = [ nose ];

Same here.
