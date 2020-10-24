From: "trepetti" <trepetti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] marker: init at 2020.04.04
Date: Sat, 24 Oct 2020 02:28:08 +0000
Message-ID: <100653.rc511263919@nixpkgs.nixlore.dev>
In-Reply-To: <100653.rc511188638@nixpkgs.nixlore.dev>
References: <100653@nixpkgs.nixlore.dev> <100653.rc511188638@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/100653#discussion_r511263919
X-GitHub-Login: trepetti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/marker/default.nix b/pkgs/applications/editors/marker/default.nix
> @@ -0,0 +1,53 @@
> [...]
> +    "--prefix=${placeholder "out"}"
> +  ];
> +
> +  meta = with stdenv.lib; {
> +    homepage = "https://fabiocolacio.github.io/Marker/";
> +    description = "Markdown editor for the Linux desktop";
> +    maintainers = with maintainers; [ trepetti ];
> +    license = licenses.gpl3Only;

I just opened an [issue](https://github.com/fabiocolacio/Marker/issues/335) and will get to the bottom of this. I didn't actually see any reference to the LGPL in the sources or license file itself, but agree that it is not clear if it is GPL3 or GPL3+.
