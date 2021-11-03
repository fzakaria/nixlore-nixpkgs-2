From: "simonkampe" <simonkampe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] snapmaker-luban: init at 4.0.3
Date: Wed, 03 Nov 2021 13:54:39 +0000
Message-ID: <144156.rc741962172@nixpkgs.nixlore.dev>
In-Reply-To: <144156.rc741437047@nixpkgs.nixlore.dev>
References: <144156@nixpkgs.nixlore.dev> <144156.rc741437047@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144156#discussion_r741962172
X-GitHub-Login: simonkampe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/snapmaker-luban/default.nix b/pkgs/applications/misc/snapmaker-luban/default.nix
> @@ -0,0 +1,81 @@
> [...]
> +    icon = "snapmaker-luban";
> +    inherit desktopName;
> +    genericName = meta.description;
> +    categories = "Office;Printing;";
> +  };
> +
> +  meta = with lib; {
> +    description = "Snapmaker Luban is an easy-to-use 3-in-1 software tailor-made for Snapmaker machines.";

Done :)
