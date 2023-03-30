From: "lucasew" <lucasew@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] notes: init at 2.2.0
Date: Thu, 30 Mar 2023 21:16:00 +0000
Message-ID: <223554.rc1153795452@nixpkgs.nixlore.dev>
In-Reply-To: <223554.patch.516ca7d8a332@nixpkgs.nixlore.dev>
References: <223554@nixpkgs.nixlore.dev> <223554.patch.516ca7d8a332@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/223554#discussion_r1153795452
X-GitHub-Login: lucasew
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/office/notes/default.nix b/pkgs/applications/office/notes/default.nix
> @@ -0,0 +1,39 @@
> [...]
> +    wrapQtAppsHook
> +  ];
> +
> +  buildInputs = [
> +    qtbase
> +  ];
> +
> +  cmakeFlags = [ "-DUPDATE_CHECKER=OFF" ];

Move this line to before `nativeBuildInputs`
