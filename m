From: "kalbasit" <kalbasit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] chroma: init at 0.8.0
Date: Fri, 14 Aug 2020 22:16:01 +0000
Message-ID: <95361.rc470887532@nixpkgs.nixlore.dev>
In-Reply-To: <95361.patch.1f6d8426fd03@nixpkgs.nixlore.dev>
References: <95361@nixpkgs.nixlore.dev> <95361.patch.1f6d8426fd03@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95361#discussion_r470887532
X-GitHub-Login: kalbasit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/text/chroma/default.nix b/pkgs/tools/text/chroma/default.nix
> @@ -0,0 +1,24 @@
> [...]
> +
> +  subPackages = [ "cmd/chroma" ];
> +
> +  meta = with lib; {
> +    description = "A general purpose syntax highlighter in pure Go";
> +    license = licenses.mit;
> +    maintainers = [ maintainers.sternenseemann ];
> +    platforms = platforms.unix;

This is not needed.
