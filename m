From: "mausch" <mausch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] xu4: init at 1.4.3
Date: Tue, 14 Apr 2026 18:21:54 +0000
Message-ID: <181866.rc3081560162@nixpkgs.nixlore.dev>
In-Reply-To: <181866.rc3080292932@nixpkgs.nixlore.dev>
References: <181866@nixpkgs.nixlore.dev> <181866.rc3080292932@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181866#discussion_r3081560162
X-GitHub-Login: mausch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/xu/xu4/package.nix b/pkgs/by-name/xu/xu4/package.nix
> @@ -0,0 +1,77 @@
> [...]
> +  '';
> +
> +  meta = with lib; {
> +    homepage = "https://xu4.sourceforge.net/";
> +    description = "Remake of the computer game Ultima IV";
> +    license = licenses.gpl2Plus;
> +    platforms = [ "x86_64-linux" ];
> +    maintainers = with maintainers; [ mausch ];

applied in https://github.com/NixOS/nixpkgs/pull/181866/changes/eab8635bae56ad99266a5373bee63a96b93a4bf5
