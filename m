From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] pip-audit: init at 2.0.0
Date: Mon, 21 Mar 2022 08:21:07 +0000
Message-ID: <163588.rc830847616@nixpkgs.nixlore.dev>
In-Reply-To: <163588.rc825360225@nixpkgs.nixlore.dev>
References: <163588@nixpkgs.nixlore.dev> <163588.rc825360225@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/163588#discussion_r830847616
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/pip-audit/default.nix b/pkgs/development/tools/pip-audit/default.nix
> @@ -0,0 +1,77 @@
> [...]
> +    html5lib
> +    packaging
> +    pip-api
> +    progress
> +    resolvelib
> +  ];
> +
> +  checkInputs = with py.pkgs; [

Thanks
