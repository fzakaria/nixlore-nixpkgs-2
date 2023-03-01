From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] findex: 0.7.1 -> 0.7.2
Date: Wed, 01 Mar 2023 19:00:31 +0000
Message-ID: <219032.rc1122183302@nixpkgs.nixlore.dev>
In-Reply-To: <219032.patch.d5454fd3fa6b@nixpkgs.nixlore.dev>
References: <219032@nixpkgs.nixlore.dev> <219032.patch.d5454fd3fa6b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/219032#discussion_r1122183302
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/findex/default.nix b/pkgs/applications/misc/findex/default.nix
> @@ -1,32 +1,48 @@
> [...]
>    meta = with lib; {
>      description = "Highly customizable application finder written in Rust and uses Gtk3";
> -    homepage = "https://github.com/mdgaziur/findex";
> +    homepage = "https://github.com/mdgaziur/Findex";
>      license = licenses.gpl3Only;
>      platforms = platforms.linux;
> -    maintainers = [ maintainers.pinkcreeper100 ];
> +    maintainers = with maintainers; [ maintainers.pinkcreeper100 ];

Do you understand this line?
