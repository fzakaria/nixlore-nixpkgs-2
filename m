From: "mausch" <mausch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] easyabc: init at 1.3.8.6
Date: Sat, 17 Jun 2023 14:40:23 +0000
Message-ID: <237197.rc1233072744@nixpkgs.nixlore.dev>
In-Reply-To: <237197.rc1225950359@nixpkgs.nixlore.dev>
References: <237197@nixpkgs.nixlore.dev> <237197.rc1225950359@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/237197#discussion_r1233072744
X-GitHub-Login: mausch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/easyabc/default.nix b/pkgs/applications/audio/easyabc/default.nix
> @@ -0,0 +1,56 @@
> [...]
> +
> +  meta = with lib; {
> +    description = "abc music notation editor";
> +    homepage = "https://easyabc.sourceforge.net/";
> +    license = licenses.gpl2;
> +    platforms = platforms.linux;
> +    maintainers = with maintainers; [ mausch ];
> +  };

Applied in https://github.com/NixOS/nixpkgs/pull/237197/commits/5fa3e97bef6ce3b29331a1d0cfc006132d3c79ed
