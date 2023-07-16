From: "gaelreyrol" <gaelreyrol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ipatool: init at 2.1.3
Date: Sun, 16 Jul 2023 10:20:40 +0000
Message-ID: <243662.rc1264655607@nixpkgs.nixlore.dev>
In-Reply-To: <243662.rc1264587684@nixpkgs.nixlore.dev>
References: <243662@nixpkgs.nixlore.dev> <243662.rc1264587684@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243662#discussion_r1264655607
X-GitHub-Login: gaelreyrol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/ipatool/default.nix b/pkgs/applications/misc/ipatool/default.nix
> @@ -0,0 +1,52 @@
> [...]
> +
> +  meta = with lib; {
> +    description = "Command-line tool that allows searching and downloading app packages (known as ipa files) from the iOS App Store";
> +    homepage = "https://github.com/majd/ipatool";
> +    changelog = "https://github.com/majd/ipatool/blob/${src.rev}/CHANGELOG.md";
> +    license = licenses.mit;
> +    maintainers = with maintainers; [ gaelreyrol ];
> +    mainProgram = "ipatool";

Yep it is not necessary here.
