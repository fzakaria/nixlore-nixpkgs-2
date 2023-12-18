From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] lomiri.lomiri-url-dispatcher: init at 0.1.3
Date: Mon, 18 Dec 2023 23:04:01 +0000
Message-ID: <259377.rc1430734684@nixpkgs.nixlore.dev>
In-Reply-To: <259377.patch.128551827c02@nixpkgs.nixlore.dev>
References: <259377@nixpkgs.nixlore.dev> <259377.patch.128551827c02@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/259377#discussion_r1430734684
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/lomiri/services/lomiri-url-dispatcher/default.nix b/pkgs/desktops/lomiri/services/lomiri-url-dispatcher/default.nix
> @@ -0,0 +1,159 @@
> [...]
> +  nativeCheckInputs = [
> +    dbus
> +    sqlite
> +  ];
> +
> +  cmakeFlags = [
> +    "-DLOCAL_INSTALL=ON"
> +    "-Denable_mirclient=OFF"

i assume this will be changed once the lomiri is up and running?
