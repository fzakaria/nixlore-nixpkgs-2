From: "davidak" <davidak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] corehunt: init at 4.2.0
Date: Sat, 24 Jul 2021 06:39:30 +0000
Message-ID: <131093.rc675958179@nixpkgs.nixlore.dev>
In-Reply-To: <131093.patch.5d278cefcefd@nixpkgs.nixlore.dev>
References: <131093@nixpkgs.nixlore.dev> <131093.patch.5d278cefcefd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/131093#discussion_r675958179
X-GitHub-Login: davidak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/corehunt/default.nix b/pkgs/applications/misc/corehunt/default.nix
> @@ -0,0 +1,31 @@
> [...]
> +    qtbase
> +    libcprime
> +  ];
> +
> +  meta = with lib; {
> +    description = "A file finder utility from the C Suite";
> +    homepage = "https://gitlab.com/cubocore/coreapps/corehunt";
> +    license = licenses.gpl3Plus;

where do you got the `Plus`?

https://gitlab.com/cubocore/coreapps/corehunt/-/blob/master/LICENSE
