From: "bobvanderlinden" <bobvanderlinden@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] espanso: 0.7.3 -> 2.1.8
Date: Wed, 10 May 2023 13:25:04 +0000
Message-ID: <231062.rc1189908320@nixpkgs.nixlore.dev>
In-Reply-To: <231062.patch.f28bc28062c8@nixpkgs.nixlore.dev>
References: <231062@nixpkgs.nixlore.dev> <231062.patch.f28bc28062c8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/231062#discussion_r1189908320
X-GitHub-Login: bobvanderlinden
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/office/espanso/default.nix b/pkgs/applications/office/espanso/default.nix
> @@ -1,69 +1,100 @@
> [...]
>    '';
>  
>    meta = with lib; {
>      description = "Cross-platform Text Expander written in Rust";
>      homepage = "https://espanso.org";
>      license = licenses.gpl3Plus;
> -    maintainers = with maintainers; [ kimat ];
> +    maintainers = with maintainers; [ kimat thehedgeh0g ];

[As requested](https://github.com/NixOS/nixpkgs/pull/208949#issuecomment-1540896086), adding @theHedgehog0.
