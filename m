From: "malte-v" <malte-v@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] soju: init at 0.1.2
Date: Thu, 20 May 2021 18:59:52 +0000
Message-ID: <123815.rc636391033@nixpkgs.nixlore.dev>
In-Reply-To: <123815.rc636363825@nixpkgs.nixlore.dev>
References: <123815@nixpkgs.nixlore.dev> <123815.rc636363825@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123815#discussion_r636391033
X-GitHub-Login: malte-v
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/soju/default.nix b/pkgs/applications/networking/soju/default.nix
> @@ -0,0 +1,38 @@
> [...]
> +    installManPage doc/soju.1
> +  '';
> +
> +  meta = with lib; {
> +    description = "A user-friendly IRC bouncer";
> +    homepage = "https://soju.im";
> +    license = licenses.agpl3Only;
> +    maintainers = with maintainers; [ malvo ];

Oops, thought I already did that ._.
