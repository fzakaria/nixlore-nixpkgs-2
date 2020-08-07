From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pipr: init at 0.0.12
Date: Fri, 07 Aug 2020 00:40:57 +0000
Message-ID: <94810.rc466758637@nixpkgs.nixlore.dev>
In-Reply-To: <94810.patch.416cfc71c0dd@nixpkgs.nixlore.dev>
References: <94810@nixpkgs.nixlore.dev> <94810.patch.416cfc71c0dd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94810#discussion_r466758637
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/pipr/default.nix b/pkgs/applications/misc/pipr/default.nix
> @@ -0,0 +1,29 @@
> [...]
> +
> +  buildInputs = [ bubblewrap ];
> +
> +  meta = with stdenv.lib; {
> +    description = "A commandline-tool to interactively write shell pipelines";
> +    homepage = "https://github.com/ElKowar/pipr";
> +    license = licenses.mit;
> +    maintainers = maintainers.elkowar;

```suggestion
    maintainers = with maintainers; [ elkowar ];
```

This should be a list.
