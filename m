From: "legendofmiracles" <legendofmiracles@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] trse: init at 0.13.337
Date: Wed, 26 Jan 2022 15:50:03 +0000
Message-ID: <156846.rc792780084@nixpkgs.nixlore.dev>
In-Reply-To: <156846.patch.b876d9a96806@nixpkgs.nixlore.dev>
References: <156846@nixpkgs.nixlore.dev> <156846.patch.b876d9a96806@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/156846#discussion_r792780084
X-GitHub-Login: legendofmiracles
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/trse/default.nix b/pkgs/applications/editors/trse/default.nix
> @@ -0,0 +1,57 @@
> [...]
> +    qtbase
> +  ];
> +
> +  qmakeFlags = [
> +    "TRSE.pro"
> +  ];
> +
> +  postInstall = ''

Are project templates and the tutorials meant to be used by the user? 

Maybe $out/share/doc is more applicable
