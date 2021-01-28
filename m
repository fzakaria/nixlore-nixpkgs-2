From: "ryneeverett" <ryneeverett@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] giara: init at 0.3
Date: Thu, 28 Jan 2021 06:07:32 +0000
Message-ID: <110939.rc565841417@nixpkgs.nixlore.dev>
In-Reply-To: <110939.patch.a0c8966fb302@nixpkgs.nixlore.dev>
References: <110939@nixpkgs.nixlore.dev> <110939.patch.a0c8966fb302@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110939#discussion_r565841417
X-GitHub-Login: ryneeverett
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/giara/default.nix b/pkgs/applications/networking/giara/default.nix
> @@ -0,0 +1,68 @@
> [...]
> +    beautifulsoup4
> +  ];
> +
> +  # Fix setup-hooks https://github.com/NixOS/nixpkgs/issues/56943
> +  strictDeps = false;
> +
> +  meta = with lib; {
> +    description = "A Reddit app, built with Python, GTK and Handy. Created with mobile Linux in mind.";

meta.description should not have a period at the end
