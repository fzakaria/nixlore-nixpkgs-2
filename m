From: "futile" <futile@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] kotlin-language-server: init at 1.1.1
Date: Mon, 24 May 2021 16:46:55 +0000
Message-ID: <118348.rc638116382@nixpkgs.nixlore.dev>
In-Reply-To: <118348.patch.82af88c108f4@nixpkgs.nixlore.dev>
References: <118348@nixpkgs.nixlore.dev> <118348.patch.82af88c108f4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118348#discussion_r638116382
X-GitHub-Login: futile
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/kotlin-language-server/default.nix b/pkgs/development/tools/kotlin-language-server/default.nix
> @@ -0,0 +1,77 @@
> [...]
> +  '';
> +
> +  meta = with lib; {
> +    description = "Intelligent Kotlin support for any editor/IDE using the Language Server Protocol";
> +    homepage = "https://github.com/fwcd/kotlin-language-server";
> +    license = licenses.mit;
> +    maintainers = [ maintainers.critbase ];
> +    platforms = platforms.linux;

Mhhm, maybe more platforms are supported? I'd think `darwin` might just be supported, and theoretically maybe even windows (even though nix itself doesn't run on windows yet)? So maybe `platforms.unix` or `platforms.all` might be possible here.
