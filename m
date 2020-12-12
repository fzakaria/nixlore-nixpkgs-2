From: "wahjava" <wahjava@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] getmail6: init at 6.9
Date: Sat, 12 Dec 2020 11:33:47 +0000
Message-ID: <104054.rc541559011@nixpkgs.nixlore.dev>
In-Reply-To: <104054.rc528930692@nixpkgs.nixlore.dev>
References: <104054@nixpkgs.nixlore.dev> <104054.rc528930692@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104054#discussion_r541559011
X-GitHub-Login: wahjava
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/getmail6/default.nix b/pkgs/tools/networking/getmail6/default.nix
> @@ -0,0 +1,30 @@
> [...]
> +  '';
> +
> +  meta = with stdenv.lib; {
> +    description = "A program for retrieving mail";
> +    homepage = "https://getmail6.org";
> +    updateWalker = true;
> +    license = licenses.gpl2Plus;
> +    platforms = platforms.all;

Thank you for your suggestion. I have implemented it.
