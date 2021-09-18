From: "legendofmiracles" <legendofmiracles@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] autorestic: init at 1.2.0
Date: Sat, 18 Sep 2021 02:21:34 +0000
Message-ID: <138350.rc711426127@nixpkgs.nixlore.dev>
In-Reply-To: <138350.patch.fd010f6ba6c4@nixpkgs.nixlore.dev>
References: <138350@nixpkgs.nixlore.dev> <138350.patch.fd010f6ba6c4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/138350#discussion_r711426127
X-GitHub-Login: legendofmiracles
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/backup/autorestic/default.nix b/pkgs/tools/backup/autorestic/default.nix
> @@ -0,0 +1,36 @@
> [...]
> +  '';
> +
> +  meta = with lib; {
> +    description = "High level CLI utility for restic";
> +    homepage = "https://github.com/cupcakearmy/autorestic";
> +    license = licenses.asl20;
> +    maintainers = with maintainers; [ renesat ];
> +    platforms = platforms.linux ++ platforms.darwin;

Set by buildGoModule. Only set this unless it really doesn't support anything else. But i wouldn't know why it couldn't support FreeBSD.
