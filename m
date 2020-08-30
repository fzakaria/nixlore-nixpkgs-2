From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] somafm-cli: init at 0.3.1
Date: Sun, 30 Aug 2020 12:00:49 +0000
Message-ID: <96388.rc479761157@nixpkgs.nixlore.dev>
In-Reply-To: <96388.rc478155152@nixpkgs.nixlore.dev>
References: <96388@nixpkgs.nixlore.dev> <96388.rc478155152@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96388#discussion_r479761157
X-GitHub-Login: aanderse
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

Oof! I hate giving bad advice so thanks for bringing that up. I think historically people asked for it to always be there so maybe a point to bring up on discourse to raise awareness? Thanks for mentioning to me! And again... sorry for the bad advice!
