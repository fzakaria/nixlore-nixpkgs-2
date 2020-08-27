From: "stigtsp" <stigtsp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] somafm-cli: init at 0.3.1
Date: Thu, 27 Aug 2020 05:55:16 +0000
Message-ID: <96388.rc478155152@nixpkgs.nixlore.dev>
In-Reply-To: <96388.patch.6f2fa2a7fb24@nixpkgs.nixlore.dev>
References: <96388@nixpkgs.nixlore.dev> <96388.patch.6f2fa2a7fb24@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96388#discussion_r478155152
X-GitHub-Login: stigtsp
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

I don't have a Darwin box right now, so unable to test, but dependencies are available for Darwin. Is there another reason why it's limited to linux?

```suggestion
```
