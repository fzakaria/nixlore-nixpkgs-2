From: "IreneKnapp" <IreneKnapp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tenacity: init at 0.0.1
Date: Mon, 01 Nov 2021 21:44:33 +0000
Message-ID: <144078.rc740550534@nixpkgs.nixlore.dev>
In-Reply-To: <144078.rc740269055@nixpkgs.nixlore.dev>
References: <144078@nixpkgs.nixlore.dev> <144078.rc740269055@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144078#discussion_r740550534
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

I have no idea, this is a part that was in the Audacity package. I have to admit that I haven't tried running these tests before, so I'm not sure which test it even refers to. Do you know how to run that test, by any chance? I'd be happy to try it out if so.
