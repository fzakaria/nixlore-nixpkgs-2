From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tlclient: init at 4.12.0
Date: Sun, 10 Jan 2021 17:31:43 +0000
Message-ID: <106052.rc554598411@nixpkgs.nixlore.dev>
In-Reply-To: <106052.patch.ca9c13d1bf9d@nixpkgs.nixlore.dev>
References: <106052@nixpkgs.nixlore.dev> <106052.patch.ca9c13d1bf9d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/106052#discussion_r554598411
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/remote/tlclient/default.nix b/pkgs/applications/networking/remote/tlclient/default.nix
> @@ -0,0 +1,69 @@
> [...]
> +    description = "Linux remote desktop client built on open source technology";
> +    license = {
> +      fullName = "Cendio End User License Agreement 3.2";
> +      url = "https://www.cendio.com/thinlinc/docs/legal/eula";
> +      free = false;
> +    };
> +    homepage = "https://www.cendio.com/";
> +    maintainers = [ "Scott Hamilton <sgn.hamilton+nixpkgs@protonmail.com>" ];

Why not add yourself to `maintainers.nix`? That way, you can receive notifications for this package when someone changes it.
