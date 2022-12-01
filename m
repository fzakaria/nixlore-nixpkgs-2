From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] olaris-server: init at 0.4.0
Date: Thu, 01 Dec 2022 12:03:42 +0000
Message-ID: <203710.rc1037028535@nixpkgs.nixlore.dev>
In-Reply-To: <203710.patch.370593baf8cc@nixpkgs.nixlore.dev>
References: <203710@nixpkgs.nixlore.dev> <203710.patch.370593baf8cc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/203710#discussion_r1037028535
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/olaris/default.nix b/pkgs/servers/olaris/default.nix
> @@ -0,0 +1,53 @@
> [...]
> +
> +
> +  meta = with lib; {
> +    homepage = "https://gitlab.com/olaris/olaris-server";
> +    description = "A media manager and transcoding server.";
> +    changelog = "https://gitlab.com/olaris/olaris-server/-/releases/v${version}";
> +    license = lib.licenses.gpl3Only;
> +    maintainers = with lib.maintainers; [ urandom ];

We don't need lib here and with lib. Choose one.
