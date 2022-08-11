From: "aveltras" <aveltras@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cinny-desktop: init at 2.1.1
Date: Thu, 11 Aug 2022 16:16:58 +0000
Message-ID: <185427.rc943672624@nixpkgs.nixlore.dev>
In-Reply-To: <185427.rc943456704@nixpkgs.nixlore.dev>
References: <185427@nixpkgs.nixlore.dev> <185427.rc943456704@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/185427#discussion_r943672624
X-GitHub-Login: aveltras
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/cinny-desktop/default.nix b/pkgs/applications/networking/instant-messengers/cinny-desktop/default.nix
> @@ -0,0 +1,42 @@
> [...]
> +  nativeBuildInputs = [
> +    autoPatchelfHook
> +    dpkg
> +  ];
> +
> +  buildInputs = [
> +    openssl
> +    webkitgtk

I've pushed a rebase with your suggestions.
