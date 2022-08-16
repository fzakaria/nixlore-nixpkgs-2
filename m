From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] o: init at 2.55.1
Date: Tue, 16 Aug 2022 07:33:53 +0000
Message-ID: <184506.rc946430738@nixpkgs.nixlore.dev>
In-Reply-To: <184506.patch.c6f7c997927e@nixpkgs.nixlore.dev>
References: <184506@nixpkgs.nixlore.dev> <184506.patch.c6f7c997927e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/184506#discussion_r946430738
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/o/default.nix b/pkgs/applications/editors/o/default.nix
> @@ -0,0 +1,39 @@
> [...]
> +  '';
> +
> +  meta = with lib; {
> +    description = "Config-free text editor and IDE limited to VT100";
> +    homepage = "https://github.com/xyproto/o";
> +    license = licenses.bsd3;
> +    maintainers = with maintainers; [ sikmir ];
> +    platforms = platforms.unix;

That is the default which shouldn't be repeated.
