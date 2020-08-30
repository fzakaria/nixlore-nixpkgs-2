From: "danieldk" <danieldk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] somafm-cli: init at 0.3.1
Date: Sun, 30 Aug 2020 06:22:49 +0000
Message-ID: <96388.rc479728115@nixpkgs.nixlore.dev>
In-Reply-To: <96388.rc478155152@nixpkgs.nixlore.dev>
References: <96388@nixpkgs.nixlore.dev> <96388.rc478155152@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96388#discussion_r479728115
X-GitHub-Login: danieldk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/somafm-cli/default.nix b/pkgs/tools/misc/somafm-cli/default.nix
> @@ -0,0 +1,35 @@
> [...]
> +    wrapProgram $out/bin/somafm --prefix PATH ":" ${curl}/bin:${jq}/bin:${mpv}/bin ;
> +  '';
> +
> +  meta = with stdenv.lib; {
> +    description = "Listen to SomaFM in your terminal via pure bash";
> +    homepage = "https://github.com/rockymadden/somafm-cli";
> +    license = licenses.mit;
> +    platforms = platforms.linux;

@aanderse I have been telling people to remove it when it is `all`, since `platforms.all` is the default :wink: . I started doing that when a committer somewhere told someone (possibly me) to do that.

I am fine either way.
