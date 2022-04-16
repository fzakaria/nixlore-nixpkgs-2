From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ydict: init at 2.2.0
Date: Sat, 16 Apr 2022 20:24:45 +0000
Message-ID: <168771.rc851667693@nixpkgs.nixlore.dev>
In-Reply-To: <168771.patch.11e2a04e8ad6@nixpkgs.nixlore.dev>
References: <168771@nixpkgs.nixlore.dev> <168771.patch.11e2a04e8ad6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/168771#discussion_r851667693
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/ydict/default.nix b/pkgs/applications/misc/ydict/default.nix
> @@ -0,0 +1,28 @@
> [...]
> +  doCheck = false;
> +
> +  meta = with lib; {
> +    description = "A command-line Chinese dictionary";
> +    homepage = "https://github.com/TimothyYe/ydict";
> +    license = licenses.mit;
> +    platforms = platforms.linux;
> +    maintainers = with maintainers; [ zendo ];

Please add yourself as a maintainer by adding an alphabetically sorted entry to `maintainers/maintainer-list.nix` and commit this change into a separate commit with the message ``maintainers: add NAME`` into this PR.
