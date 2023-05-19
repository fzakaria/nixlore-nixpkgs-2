From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] whatsapp-chat-exporter: init at 0.9.1
Date: Fri, 19 May 2023 13:34:59 +0000
Message-ID: <232720.rc1198966154@nixpkgs.nixlore.dev>
In-Reply-To: <232720.patch.a043fafe3dae@nixpkgs.nixlore.dev>
References: <232720@nixpkgs.nixlore.dev> <232720.patch.a043fafe3dae@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/232720#discussion_r1198966154
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/whatsapp-chat-exporter/default.nix b/pkgs/tools/misc/whatsapp-chat-exporter/default.nix
> @@ -0,0 +1,45 @@
> [...]
> +    description = "WhatsApp database parser";
> +    changelog = "https://github.com/KnugiHK/Whatsapp-Chat-Exporter/releases/tag/${version}";
> +    longDescription = ''
> +      A customizable Android and iPhone WhatsApp database parser that will give
> +      you the history of your WhatsApp conversations inHTML and JSON. Android
> +      Backup Crypt12, Crypt14 and Crypt15 supported.
> +    '';
> +    license = licenses.mit;

```suggestion
    license = licenses.mit;
    mainProgram = "wtsexporter";
```
