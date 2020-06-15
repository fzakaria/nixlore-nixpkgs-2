From: "hcssmith" <hcssmith@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Submit/stagit gopher
Date: Mon, 15 Jun 2020 18:54:23 +0000
Message-ID: <90502.rc440379700@nixpkgs.nixlore.dev>
In-Reply-To: <90502.rc440370515@nixpkgs.nixlore.dev>
References: <90502@nixpkgs.nixlore.dev> <90502.rc440370515@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/90502#discussion_r440379700
X-GitHub-Login: hcssmith
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/stagit-gopher/default.nix b/pkgs/development/tools/stagit-gopher/default.nix
> @@ -0,0 +1,24 @@
> [...]
> +  buildInputs = [ libgit2 ];
> +
> +  meta = with stdenv.lib; {
> +    homepage = "https://git.codemadness.org/stagit-gopher/file/README.html";
> +    description = "Static git site generator for gopher";
> +    license = licenses.mit;
> +    platforms = platforms.all;
> +    maintainers = with maintaininers; [ hcssmith ];

OK, I've corrected the typo, not sure how i missed that given that I wrote it two words before, and I have moved the } back two spaces which I think is what you meant.
