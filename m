From: "MoritzBoehme" <MoritzBoehme@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] fsrx: init at 1.0.0
Date: Tue, 14 Jun 2022 16:41:12 +0000
Message-ID: <177065.rc897054870@nixpkgs.nixlore.dev>
In-Reply-To: <177065.rc894741932@nixpkgs.nixlore.dev>
References: <177065@nixpkgs.nixlore.dev> <177065.rc894741932@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/177065#discussion_r897054870
X-GitHub-Login: MoritzBoehme
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/fsrx/default.nix b/pkgs/tools/misc/fsrx/default.nix
> @@ -0,0 +1,32 @@
> [...]
> +
> +  cargoSha256 = "sha256-5h+ou9FLCG/WWMEQPsCTa1q+PovxUJs+6lzQ0L2bKIs=";
> +
> +  passthru = {
> +    updateScript = gitUpdater {
> +      inherit pname version;
> +      rev-prefix = "v";
> +    };

Oh okay, thanks for the heads-up
