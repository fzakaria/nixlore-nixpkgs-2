From: "wineee" <wineee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] lomiri.lomiri-ui-toolkit: init at 1.3.5011
Date: Sun, 15 Oct 2023 10:08:37 +0000
Message-ID: <241717.rc1359847077@nixpkgs.nixlore.dev>
In-Reply-To: <241717.rc1359750161@nixpkgs.nixlore.dev>
References: <241717@nixpkgs.nixlore.dev> <241717.rc1359750161@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/241717#discussion_r1359847077
X-GitHub-Login: wineee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/lomiri/qml/lomiri-ui-toolkit/default.nix b/pkgs/desktops/lomiri/qml/lomiri-ui-toolkit/default.nix
> @@ -0,0 +1,337 @@
> [...]
> +
> +      Other features:
> +        - localisation through gettext
> +    '';
> +    homepage = "https://gitlab.com/ubports/development/core/lomiri-ui-toolkit";
> +    license = with licenses; [ gpl3Only cc-by-sa-30 ];
> +    maintainers = teams.lomiri.members;
> +    platforms = platforms.linux;

`meta.mainProgram` should only for `bin` (or `out` if here is no `bin` ouput),  seems `lomiri-ui-toolkit-launcher` is  in `dev`
