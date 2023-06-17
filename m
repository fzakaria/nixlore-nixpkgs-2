From: "figsoda" <figsoda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] twitch-cli: init at 1.1.19
Date: Sat, 17 Jun 2023 02:38:46 +0000
Message-ID: <238152.rc1232935258@nixpkgs.nixlore.dev>
In-Reply-To: <238152.patch.ac7c37a5d60f@nixpkgs.nixlore.dev>
References: <238152@nixpkgs.nixlore.dev> <238152.patch.ac7c37a5d60f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/238152#discussion_r1232935258
X-GitHub-Login: figsoda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/twitch-cli/default.nix b/pkgs/development/tools/twitch-cli/default.nix
> @@ -0,0 +1,29 @@
> [...]
> +
> +  meta = with lib; {
> +    description = "The official Twitch CLI to make developing on Twitch easier";
> +    homepage = "https://github.com/twitchdev/twitch-cli";
> +    license = licenses.asl20;
> +    mainProgram = "twitch";
> +    maintainers = with maintainers; [ benediktbroich ];
> +    platforms = platforms.all;

we can use `buildGoModule`'s defaults here

```suggestion
```
