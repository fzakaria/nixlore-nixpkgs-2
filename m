From: "Kranzes" <Kranzes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] camelot: init at 0.11.0
Date: Wed, 29 Mar 2023 20:57:01 +0000
Message-ID: <222708.rc1152477266@nixpkgs.nixlore.dev>
In-Reply-To: <222708.patch.b14591adf949@nixpkgs.nixlore.dev>
References: <222708@nixpkgs.nixlore.dev> <222708.patch.b14591adf949@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222708#discussion_r1152477266
X-GitHub-Login: Kranzes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/camelot/default.nix b/pkgs/development/python-modules/camelot/default.nix
> @@ -0,0 +1,64 @@
> [...]
> +    click
> +    pdfminer
> +    openpyxl
> +    pypdf
> +    opencv3
> +  ];
> +
> +  nativeCheckInputs = [

What's the point in having these if you end up disabling the checks/tests a couple of lines below?
