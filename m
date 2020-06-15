From: "IvarWithoutBones" <IvarWithoutBones@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Submit/stagit gopher
Date: Mon, 15 Jun 2020 18:37:03 +0000
Message-ID: <90502.rc440370515@nixpkgs.nixlore.dev>
In-Reply-To: <90502.patch.9a8e69f734b6@nixpkgs.nixlore.dev>
References: <90502@nixpkgs.nixlore.dev> <90502.patch.9a8e69f734b6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/90502#discussion_r440370515
X-GitHub-Login: IvarWithoutBones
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

Typo here, causing ofborg to fail.
```suggestion
    maintainers = with maintainers; [ hcssmith ];
```
