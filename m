From: "romildo" <romildo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] whitesur-cursors: init at unstable-2022-06-17
Date: Thu, 31 Mar 2022 14:56:58 +0000
Message-ID: <166264.rc839710572@nixpkgs.nixlore.dev>
In-Reply-To: <166264.patch.3e5788b456e9@nixpkgs.nixlore.dev>
References: <166264@nixpkgs.nixlore.dev> <166264.patch.3e5788b456e9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/166264#discussion_r839710572
X-GitHub-Login: romildo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/icons/whitesur-cursors/default.nix b/pkgs/data/icons/whitesur-cursors/default.nix
> @@ -0,0 +1,26 @@
> [...]
> +    cp -r dist $out/share/icons/WhiteSur-cursors
> +  '';
> +
> +  meta = with lib; {
> +    description = "WhiteSur cursors theme for linux desktops";
> +    homepage = "https://github.com/vinceliuice/WhiteSur-cursors";
> +    platforms = platforms.linux;
> +    license = licenses.gpl3;

`gpl3Only` or `gpl3Plus`?
