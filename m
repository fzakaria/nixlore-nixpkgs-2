From: "nagy" <nagy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dorion: init
Date: Thu, 07 Sep 2023 14:03:02 +0000
Message-ID: <253572.rc1318663997@nixpkgs.nixlore.dev>
In-Reply-To: <253572@nixpkgs.nixlore.dev>
References: <253572@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/253572#discussion_r1318663997
X-GitHub-Login: nagy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/dorion/default.nix b/pkgs/applications/networking/instant-messengers/dorion/default.nix
> @@ -0,0 +1,67 @@
> [...]
> +
> +  meta = {
> +    homepage = "https://github.com/SpikeHD/Dorion";
> +    description = "Tiny alternative Discord client";
> +    license = lib.licenses.gpl3Only;
> +    mainProgram = "dorion";
> +    maintainers = with lib.maintainers; [ ];
> +    platforms = lib.platforms.linux;

I dont think this is correct. `lib.platforms.linux` includes things like aarch64-linux but we are only shipping amd64.
