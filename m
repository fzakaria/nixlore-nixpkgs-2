From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] nerd-dictation: init at unstable-2022-07-12
Date: Tue, 06 Jun 2023 21:36:30 +0000
Message-ID: <185148.rc1220401328@nixpkgs.nixlore.dev>
In-Reply-To: <185148.rc939054785@nixpkgs.nixlore.dev>
References: <185148@nixpkgs.nixlore.dev> <185148.rc939054785@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/185148#discussion_r1220401328
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/accessibility/nerd-dictation/default.nix b/pkgs/applications/accessibility/nerd-dictation/default.nix
> @@ -0,0 +1,51 @@
> [...]
> +  postPatch = ''
> +    cd package/python
> +  '';
> +
> +  # No tests.
> +  doCheck = false;
> +
> +  # Broken for some reason.

Looks like there is something for that here: https://github.com/ideasman42/nerd-dictation/pull/79
