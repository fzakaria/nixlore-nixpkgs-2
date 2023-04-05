From: "matt-snider" <matt-snider@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] ankisyncd-rs: add package for anki-sync-server-rs
Date: Wed, 05 Apr 2023 11:06:56 +0000
Message-ID: <224366.rc1158365219@nixpkgs.nixlore.dev>
In-Reply-To: <224366.patch.7fa321470335@nixpkgs.nixlore.dev>
References: <224366@nixpkgs.nixlore.dev> <224366.patch.7fa321470335@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224366#discussion_r1158365219
X-GitHub-Login: matt-snider
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/ankisyncd/default.nix b/pkgs/servers/ankisyncd/default.nix
> @@ -1,67 +1,58 @@
> [...]
> 
>    meta = with lib; {
> -    description = "Self-hosted Anki sync server";
> -    maintainers = with maintainers; [ matt-snider ];
> -    homepage = "https://github.com/ankicommunity/anki-sync-server";
> -    license = licenses.agpl3Only;
> -    platforms = platforms.linux;
> +    description = "Standalone anki sync server";

Maybe a bit more clear with: Standalone **unofficial** anki sync server
