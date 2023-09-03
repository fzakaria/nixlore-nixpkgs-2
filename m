From: "nagy" <nagy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ticktick: init at 1.0.80
Date: Sun, 03 Sep 2023 17:14:38 +0000
Message-ID: <253113.rc1314290669@nixpkgs.nixlore.dev>
In-Reply-To: <253113.patch.ee6a7153f8e5@nixpkgs.nixlore.dev>
References: <253113@nixpkgs.nixlore.dev> <253113.patch.ee6a7153f8e5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/253113#discussion_r1314290669
X-GitHub-Login: nagy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/office/ticktick/default.nix b/pkgs/applications/office/ticktick/default.nix
> @@ -0,0 +1,73 @@
> [...]
> +      "$out/share/applications/${final.pname}.desktop"
> +  '';
> +
> +  meta = with lib; {
> +    description = ''
> +      TickTick is a powerful to-do & task management app with seamless cloud
> +      synchronization across all your devices.
> +    '';

I would rather keep the description to one line and you dont need to use the name of it itself in the description. There is also `longDescription` if you want to have a place for extra text.
