From: "0xbe7a" <0xbe7a@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pferd: init at 3.0.1
Date: Wed, 02 Jun 2021 10:39:39 +0000
Message-ID: <125210.rc643836244@nixpkgs.nixlore.dev>
In-Reply-To: <125210.rc643834593@nixpkgs.nixlore.dev>
References: <125210@nixpkgs.nixlore.dev> <125210.rc643834593@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125210#discussion_r643836244
X-GitHub-Login: 0xbe7a
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/pferd/default.nix b/pkgs/tools/misc/pferd/default.nix
> @@ -0,0 +1,32 @@
> [...]
> +    certifi
> +  ];
> +
> +  meta = with lib; {
> +    homepage = "https://github.com/Garmelon/PFERD";
> +    description = "Tool for downloading course-related files from ILIAS";
> +    license = licenses.mit;
> +    maintainers = with lib.maintainers; [ _0xbe7a ];

Thanks!
