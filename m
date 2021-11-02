From: "IreneKnapp" <IreneKnapp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tenacity: init at 0.0.1
Date: Tue, 02 Nov 2021 10:08:27 +0000
Message-ID: <144078.rc740906116@nixpkgs.nixlore.dev>
In-Reply-To: <144078.rc740269055@nixpkgs.nixlore.dev>
References: <144078@nixpkgs.nixlore.dev> <144078.rc740269055@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144078#discussion_r740906116
X-GitHub-Login: IreneKnapp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/tenacity/default.nix b/pkgs/applications/audio/tenacity/default.nix
> @@ -0,0 +1,156 @@
> [...]
> +    libpthreadstubs
> +    libxkbcommon
> +    libselinux
> +    libsepol
> +    util-linux
> +  ];
> +
> +  doCheck = false; # Test fails

Thank you so much for looking into that. Done.
