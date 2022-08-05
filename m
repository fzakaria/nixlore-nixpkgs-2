From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] nerd-dictation: init at unstable-2022-07-12
Date: Fri, 05 Aug 2022 19:46:13 +0000
Message-ID: <185148.rc939174043@nixpkgs.nixlore.dev>
In-Reply-To: <185148.rc939054696@nixpkgs.nixlore.dev>
References: <185148@nixpkgs.nixlore.dev> <185148.rc939054696@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/185148#discussion_r939174043
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/accessibility/nerd-dictation/default.nix b/pkgs/applications/accessibility/nerd-dictation/default.nix
> @@ -0,0 +1,51 @@
> [...]
> +  ];
> +
> +  postPatch = ''
> +    cd package/python
> +  '';
> +
> +  # No tests.
> +  doCheck = false;

This is an app not a library so not sure what would we even import.
