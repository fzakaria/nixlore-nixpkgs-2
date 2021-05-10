From: "pacien" <pacien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] beamerpresenter: 0.1.3 -> 0.2.0
Date: Mon, 10 May 2021 04:28:00 +0000
Message-ID: <122395.rc629041013@nixpkgs.nixlore.dev>
In-Reply-To: <122395.rc628949570@nixpkgs.nixlore.dev>
References: <122395@nixpkgs.nixlore.dev> <122395.rc628949570@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122395#discussion_r629041013
X-GitHub-Login: pacien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/office/beamerpresenter/default.nix b/pkgs/applications/office/beamerpresenter/default.nix
> @@ -1,39 +1,36 @@
> [...]
> +    sha256 = "10i5nc5b5syaqvsixam4lmfiz3b5cphbjfgfqavi5jilq769792a";
>    };
>  
>    nativeBuildInputs = [ qmake installShellFiles ];
> -  buildInputs = [ qtbase qtmultimedia poppler ];
> +  buildInputs = [ qtbase qtmultimedia mupdf jbig2dec openjpeg gumbo ];
> +
> +  qmakeFlags = [ "RENDERER=mupdf" ];

It's amended.
