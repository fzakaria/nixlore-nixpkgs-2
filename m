From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] iconnconfig: init at 0.5.2-beta
Date: Fri, 27 Nov 2020 23:25:13 +0000
Message-ID: <99598.rc531806384@nixpkgs.nixlore.dev>
In-Reply-To: <99598.patch.553cf9640681@nixpkgs.nixlore.dev>
References: <99598@nixpkgs.nixlore.dev> <99598.patch.553cf9640681@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/99598#discussion_r531806384
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/iconnconfig/default.nix b/pkgs/applications/audio/iconnconfig/default.nix
> @@ -0,0 +1,47 @@
> [...]
> +
> +  enableParallelBuilding = true;
> +
> +  meta = with lib; {
> +    homepage = "https://codeberg.org/dehnhardt/IConnConfig";
> +    description = "Linux based configuration utility for IConnectivity interfaces";
> +    license = licenses.mit;
> +    maintainers = with maintainers; [ ezemtsov ];

Please add yourself to the maintaienrs list and commit it in a separate commit with the message ``maintainers: add ezemtsov``.
