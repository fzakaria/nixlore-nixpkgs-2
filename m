From: "jyooru" <jyooru@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] octofetch: init at 0.3.1
Date: Sat, 06 Nov 2021 00:15:13 +0000
Message-ID: <143831.rc744032842@nixpkgs.nixlore.dev>
In-Reply-To: <143831.rc744032632@nixpkgs.nixlore.dev>
References: <143831@nixpkgs.nixlore.dev> <143831.rc744032632@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/143831#discussion_r744032842
X-GitHub-Login: jyooru
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/octofetch/default.nix b/pkgs/tools/misc/octofetch/default.nix
> @@ -0,0 +1,31 @@
> [...]
> +  cargoSha256 = "sha256-Gzemm5HY6YwlxesQlil6R+34OtAeU2k7f/9+Lll3i8k=";
> +
> +  nativeBuildInputs = [ pkg-config ];
> +
> +  buildInputs = [ openssl ];
> +
> +  meta = with lib; {
> +    description = "Github user information on terminal";

I've just copied that directly from the [repository](https://github.com/azur1s/octofetch)'s description, should I fix it?
