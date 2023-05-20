From: "pbek" <pbek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] whatsapp-chat-exporter: init at 0.9.1
Date: Sat, 20 May 2023 08:34:45 +0000
Message-ID: <232720.rc1199580455@nixpkgs.nixlore.dev>
In-Reply-To: <232720.patch.a043fafe3dae@nixpkgs.nixlore.dev>
References: <232720@nixpkgs.nixlore.dev> <232720.patch.a043fafe3dae@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/232720#discussion_r1199580455
X-GitHub-Login: pbek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/whatsapp-chat-exporter/default.nix b/pkgs/tools/misc/whatsapp-chat-exporter/default.nix
> @@ -0,0 +1,47 @@
> [...]
> +    pycryptodome
> +    javaobj-py3
> +  ] ++ lib.optionals (withCrypt12 || withCrypt14) [
> +    pycryptodome
> +  ];
> +
> +  meta = with lib; {
> +    homepage = "https://KnugiHK/Whatsapp-Chat-Exporter";

Doesn't seem to be a valid URL.
