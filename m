From: "ajs124" <ajs124@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] sioyek: init at 1.1.0
Date: Sun, 03 Apr 2022 16:24:55 +0000
Message-ID: <167023.rc841246426@nixpkgs.nixlore.dev>
In-Reply-To: <167023.patch.e420804ed7e2@nixpkgs.nixlore.dev>
References: <167023@nixpkgs.nixlore.dev> <167023.patch.e420804ed7e2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/167023#discussion_r841246426
X-GitHub-Login: ajs124
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/sioyek/default.nix b/pkgs/applications/misc/sioyek/default.nix
> @@ -0,0 +1,57 @@
> [...]
> +
> +  meta = with lib; {
> +    description = "Sioyek is a PDF viewer designed for reading research papers and technical books.";
> +    homepage = "https://sioyek.info/";
> +    changelog = "https://github.com/ahrm/sioyek/releases";
> +    license = licenses.gpl3Only;
> +    platforms = platforms.linux;
> +    maintainers = [ mainterners.podocarp ];

```suggestion
    maintainers = [ maintainers.podocarp ];
```

does not evaluate otherwise
