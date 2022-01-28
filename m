From: "evenbrenden" <evenbrenden@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] trse: init at 0.13.337
Date: Fri, 28 Jan 2022 08:34:43 +0000
Message-ID: <156846.rc794295945@nixpkgs.nixlore.dev>
In-Reply-To: <156846.rc792780084@nixpkgs.nixlore.dev>
References: <156846@nixpkgs.nixlore.dev> <156846.rc792780084@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/156846#discussion_r794295945
X-GitHub-Login: evenbrenden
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

The tutorials are hardwired to the front page of the IDE, so I think it's right to include them. That means they can't be changed (or built) from within the program.
