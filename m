From: "critbase" <critbase@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] kotlin-language-server: init at 1.1.1
Date: Tue, 25 May 2021 03:11:42 +0000
Message-ID: <118348.rc638421442@nixpkgs.nixlore.dev>
In-Reply-To: <118348.rc638116382@nixpkgs.nixlore.dev>
References: <118348@nixpkgs.nixlore.dev> <118348.rc638116382@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118348#discussion_r638421442
X-GitHub-Login: critbase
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

I haven't tested on darwin, but it should (probably) work just the same. As for windows, there's a .bat file included that's deleted, currently. I'll go ahead and leave it in, just in case.
