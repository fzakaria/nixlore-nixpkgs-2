From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] boatswain: init at 0.3.0
Date: Sun, 23 Apr 2023 22:59:07 +0000
Message-ID: <227709.rc1174666679@nixpkgs.nixlore.dev>
In-Reply-To: <227709.patch.cf5de3e5bb0a@nixpkgs.nixlore.dev>
References: <227709@nixpkgs.nixlore.dev> <227709.patch.cf5de3e5bb0a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/227709#discussion_r1174666679
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/boatswain/default.nix b/pkgs/applications/misc/boatswain/default.nix
> @@ -0,0 +1,64 @@
> [...]
> +  meta = with lib; {
> +    description = "Control Elgato Stream Deck devices.";
> +    homepage = "https://gitlab.gnome.org/World/boatswain";
> +    mainProgram = "boatswain";
> +    license = licenses.gpl3Plus;
> +    platforms = platforms.unix;
> +    maintainers = with maintainers; [ _0xMRTT ];
> +  };

Can you test this locally on a Darwin machine? If not, please add 

```suggestion
    broken = stdenv.isDarwin;
  };
```
