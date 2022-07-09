From: "Mindavi" <Mindavi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] gnatboot: 4.1 -> 11.2.0-4
Date: Sat, 09 Jul 2022 21:56:23 +0000
Message-ID: <177579.rc917312452@nixpkgs.nixlore.dev>
In-Reply-To: <177579.patch.4b29b4965423@nixpkgs.nixlore.dev>
References: <177579@nixpkgs.nixlore.dev> <177579.patch.4b29b4965423@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/177579#discussion_r917312452
X-GitHub-Login: Mindavi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/gnatboot/default.nix b/pkgs/development/compilers/gnatboot/default.nix
> @@ -1,55 +1,106 @@
> [...]
> -    license = licenses.gpl3Plus;
> -    maintainers = [ maintainers.lucus16 ];
> -
> +    description = "GNAT, the GNU Ada Translator";
> +    homepage = "https://www.gnu.org/software/gnat";
> +    license = licenses.gpl3;
> +    maintainers = with maintainers; [ ethindp ];
>      platforms = platforms.linux;

Heh, definitely not linux-x86_64 right?
